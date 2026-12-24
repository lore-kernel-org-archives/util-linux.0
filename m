Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143235;
	b=Dc0+bnKggy7vAeGZv6E8//vWp9cUqVWJLwjTbHBfhaftJK/9mMAHh7akhGOojOEb3o0G
	 NbKS7rNmwR/yCGVs6ZUY058sLaiaJZGDuWisnuIgFgKdmrv3XH9+j8ysHVPHMJ6WWQADs
	 t32ZlrCI8a3PqlsUufyohF79BDRj/9JSPcscdyxBt512Hbw7RI63xFp797MUaYwPbJn1y
	 JU6eGxQvNUXk9nNJyW7QH45YZqFplQ2Xmzuacme2e1AVK7F8+tRd43yUQcZTOqPUzODIi
	 v+UOOy4N6VoEJM34j69Ba35TcjvVKkFTIJtOPioMGiXhNEIhsUpo7Db/DiGKLiWPscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBX8u8G2a1YBDN+/PNvVMK2UjG4h1MhEwzj2q3PVaNM=;
	b=zfa6w2N/F1jW0ySDsFFpcmvppLzXx6GocEMzSHu7hXQ7mche5G5AQwnwKtMPF0nLj2Pv
	 A2wdY0ZCAihGpWzrt2Z21K6x7epCBrLGCZQzfR6cBFiftfxpdcuTiCBEaexIu20z2Sipg
	 EUvUSSR34qlqAodvdCQ9BQMxzzdu0lnfUAQfAWw1HkncTPXqRccQ7desr+Zjm0PL9Iq5x
	 tz56tL7qKhk7QM9ZjMaeFXdjQoXQ+db/P9afzxiUP10QsMXFntb1xp8vXGtMc3a9cLZOG
	 b+aTH+M7jYlUAIS4qLU0JcaVJILvxVOQf7K+T0VznZZZgAjPUfI3HZblsQRBAUlmCBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPd1VoCX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F80606A31A
	for <util-linux@vger.kernel.org>; Thu, 24 Dec 2026 20:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPd1VoCX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82EAF1F000DA;
	Thu, 24 Dec 2026 20:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798143235;
	bh=iBX8u8G2a1YBDN+/PNvVMK2UjG4h1MhEwzj2q3PVaNM=;
	h=From:To:Cc:Subject:Date;
	b=fPd1VoCXCZT8w98nkLVaCMGecuItToEnygk7fyuZK4GT+rTZhA0KN0t6UYKSy6KaY
	 cGHKwiFUmavaNZ0cjktnZ8vRJtuHXebscP6pnyMmC9ASTobDR0ZAMne+fbnLAe8aP9
	 97E9z0T+EKB/fnfGDOpLl3v8BLXO7v64fX6RchCfBgeHFTjJXLvGQJrE0TfVaKpDHa
	 gkSVcf22AvWnG9e8vOs2cXueJQiY67yK/dBatK5RPPL7l9m8sBf1EGVluEJ37u5dUE
	 SK1X4IMcN5kQEbcyo3f+Vl2f0PBP4DEYOeBcaVpZRjbiwAgk+MZdmL1UbK4NS2rB+w
	 f4oUEYELyOq7g==
From: Zorro Lang <zlang@kernel.org>
To: util-linux@vger.kernel.org
Cc: Karel Zak <kzak@redhat.com>
Subject: [PATCH] libmount: restore the original fstype on failed mount attempts
Date: Fri, 25 Dec 2026 04:13:52 +0800
Message-ID: <20261224201352.1370907-1-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
X-Mailing-List: util-linux@vger.kernel.org
List-Id: <util-linux.vger.kernel.org>
List-Post: <mailto:util-linux@vger.kernel.org>
List-Help: <mailto:util-linux+help@vger.kernel.org>
List-Subscribe: <mailto:util-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:util-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:util-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

do_mount() temporarily substitutes @try_type for the context fstype
when trying the type, but on failure it only restores the original
when the original was non-NULL.  When the fstype is unknown and
guessed from a list (do_mount_by_pattern()), the original is NULL and
the first guessed type leaks into the context after the loop.  The
read-only fallback in mnt_context_mount() then retries with that
stale type and fails with EINVAL instead of mounting the filesystem
read-only.

The substitution happens exactly when @try_type is non-NULL, so key
the restore on that rather than on the original being non-NULL.  The
restored value may be NULL; the read-only fallback then re-runs the
type list with MS_RDONLY and succeeds.

Reproducer (btrfs seed device inside the udev re-probe window, as
seen with fstests btrfs/162):

  mkfs.btrfs /dev/<dev>
  btrfstune -S 1 /dev/<dev>
  # udev has not re-probed the device yet, so its database carries
  # only the partition UUID and no ID_FS_TYPE
  echo "E:ID_PART_ENTRY_UUID=deadbeef" > /run/udev/data/b<major>:<minor>
  mount /dev/<dev> /mnt

Without the fix mount(8) reports "wrong fs type, bad option, bad
superblock"; with the fix the filesystem is mounted read-only.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 libmount/src/context_mount.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/libmount/src/context_mount.c b/libmount/src/context_mount.c
index dd7a17b..535ed67 100644
--- a/libmount/src/context_mount.c
+++ b/libmount/src/context_mount.c
@@ -602,7 +602,14 @@ static int do_mount(struct libmnt_context *cxt, const char *try_type)
 		cxt->syscall_status = 0;
 	}
 
-	if (org_type && rc != 0) {
+	/*
+	 * Undo the temporary fstype substitution on failure.  The
+	 * original fstype may be NULL (type guessed from a list in
+	 * do_mount_by_pattern()); restoring it prevents a wrong guess
+	 * from leaking into the next attempt and lets the read-only
+	 * fallback in mnt_context_mount() re-try the full type list.
+	 */
+	if (try_type && rc != 0) {
 		__mnt_fs_set_fstype_ptr(cxt->fs, org_type);
 		org_type  = NULL;
 	}
-- 
2.52.1

