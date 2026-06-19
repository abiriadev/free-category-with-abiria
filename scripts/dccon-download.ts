import { exit, argv } from 'node:process'
import { mkdir, writeFile } from 'node:fs/promises'

async function downloadDcconImage(id: string) {
	const url = `https://dcimg5.dcinside.com/dccon.php?no=${id}`

	const res = await fetch(url, {
		headers: {
			referer: `https://dccon.dcinside.com/`,
		},
	})
	return res.arrayBuffer()
}

// get package id from cli arg
const packageId = argv[2]
if (!packageId) {
	console.error('package id is required')
	exit(1)
}

const req = await fetch('https://dccon.dcinside.com/index/package_detail', {
	method: 'POST',
	headers: {
		'content-type': 'application/x-www-form-urlencoded; charset=UTF-8',
		'x-requested-with': 'XMLHttpRequest',
	},
	body: `package_idx=${packageId}`,
})

const json = await req.json()
const details = json['detail']

await mkdir('./img', { recursive: true })

const tasks = details.map(async (detail: any) => {
	// download
	const buffer = await downloadDcconImage(detail['path'])

	const filename = `./img/${detail['package_idx']}-${detail['idx']}-${detail['title']}.${detail['ext']}`

	await writeFile(filename, Buffer.from(buffer))

	console.log(`saved ${filename}`)
})

const result = await Promise.allSettled(tasks)

console.log(`downloaded ${result.length} images`)

// failed
if (result.some(r => r.status === 'rejected')) {
	console.error(
		`failed to download ${result.filter(r => r.status === 'rejected').length} images`,
	)
}
