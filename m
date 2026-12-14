Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256975;
	b=gJWT2KL9RkNMPnVWPXYWKkL3jBHPgO/Osl2UBUxucAFEJNe8txV/SSeLqhKN35fD9Poc
	 aM/5vG1UgEcTCM53Oego/8cEHPDHjYJHuz1FcMUn2LHilTWQSdb/p74oLsxMrNdZEMblH
	 PbhRX1fR/C0jWR28NBGKc0ClmDH1BfYiGQmtfiGb8YR/Uoh4ErGludwF/7D8HAZWOSHwR
	 tHbfBX3mvnCCNNt3/XkDl09G7KfpaUFfMqCJRSuzWStcqOXaUHWDMdGs1k8VYF3cAGv11
	 UoJb91GeLD6QcKZcOBNm5BaIFeiIeM/G8tFlTGOmr7BrrgG/C3meTRd4W4Zy+ICILhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256975;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
	b=RGHl34qeKpOlSmhqZHy53G/XFJpSix1Chpy476hbKEuJR4XfkvynjJvZU3NCLwaspvrd
	 t0WKkyJLqPOOPksK7RztgDBWahTYNup4CiY1jaddDneARD3N6jZ1ScbK/UmT5LVTjJuuT
	 eiwbLFowM0yG2Wvl0368pB1rY5qageC7KDKTUAMJeX39I9uFR0RmLvJoPzzinOwmmpAV+
	 ygbHH3Ij1wCyUW967TOelXCpNVp1pG8MWyckbUXTnUfz3KjHwAj9GV3IxVD3IIlbIur4Y
	 XdfnfhMpurqR3aDKKMLeKl5jXJ70VEOYk0PqQ6ppO8yv5LapH3eAj/Nigcg8BB2QqjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f00YG3gc;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F87B606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F87B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f00YG3gc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
	b=f00YG3gcpPvKB2NMc+aqfiqSCX0jpMg6dy9Us9uduCo6k7DVpO8KlEm2Ih1/qNoyM1rM9W
	gPokiDoLJ2au5wAmEABB2jdrQoX/iaGIUM0SRHpHMQUhhe2+6E5EqCRaPgDQqfG5CF/Ojj
	BgvrMxvavn9c+N+NxVD6KQut0/lJmEU=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-212-bbLMuxK-MJiVTVqjkSYUmw-1; Mon, 14 Dec 2026 14:02:52 +0000
X-MC-Unique: bbLMuxK-MJiVTVqjkSYUmw-1
X-Mimecast-MFC-AGG-ID: bbLMuxK-MJiVTVqjkSYUmw_1797256970
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c161813a6fso1446438e87.3
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:02:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256970; x=1797861770;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeiqXaAXOAgGF3gvRi+Opo2M0dt0WB+X6xvW8mEuQAg=;
        b=FUYIWSzOZFI7xCmBovm2PGnpvKqkLCunZ/IevTGqkLEq451Zi+IGpWhydrH40pWmBl
         aaeOhohY7jSdHAR9llZJPiW6Ml6SbWF9NYGqEuqGcgml3PDMB4UjaTR1sLg/mKnTbuWF
         jPgZF/oQwXomhJ8EXvHDCswTtOexZ9y2P74Bj3VugzWBRcawkRu5oipNGaEpeJzlAqy6
         vSBxUOjzarMJNNaL/dNWfQcD4qRjvgOHovtTGjAgAB1LLI2c+qwNbSfO9PmmPxTN6qbJ
         wEPwFR4bJYe4YqPTG2sl4SpkevFxLYQsSIi8pyfJ8jUp03Htq6mkq23NMRnIYIAQfohr
         C/8A==
X-Forwarded-Encrypted: i=1; AL+hErHMkgJMJVCJktstfrdBN33bbvuTTAERcMLZIsSwDN5sjxVMvzfFc9g0kftMxoYloRHOuf/rH7iYe+gOId/5zA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrAFswOdDVLymgsJhAFmuvIT7aP1Bgje4K93Oe/ICLHxy+pDxI
	X8kt8/qe9R+iPPi8gNNWj+XWUlfxujSkSXiaYwslKbFysddzX0l/zJQrXFU+U14ZFTTy/lvwSqw
	LbbVQdfsSwE3kQ9oKjKxEm2TA7CtH9pYwBsx7R12BnwWrQO73iwCiXN+2oQSHAsUzgYMc
X-Gm-Gg: AZFdTZeT1Y/tF5HQiJfyseZZDrdm8zyYdE31vwUSEOYF1oamvkBU0YgLvfvuePw6x1B
	r3qYTGQE2zlMOq7eQRUyjMec9naTDQDMfSbE8duZ1b5aC28ZMXFfb/3LA6GItq/CjVFyoE05nd7
	ikyzioukCLY8HcbZt0/Z10J82Zcol+TJY/9nrCsx4PqIodaV/UHxbxkPpJso6vxnnt1o6ina9LY
	35hmYQoHDWpwPKzzgL6QSedNi2c3qldvWDZQAt3MhoeTcIqtZuBMtjOOhJ6MbOufWkZJWlAum6Q
	njo1XUmbiz2rZnL1c0SIm6GgMYm7XoQdev92jRnBXo8R6CIemEH2q44tLlVzVkd4h1HxuvpEws2
	mYWp4OBEf1uq8JOnlROrIFxcFC4WpSIg2cYl33+ymuQ==
X-Received: by 2002:a05:6512:3988:b0:5c4:ffcb:e05e with SMTP id 2adb3069b0e04-5c5189b59f4mr1403424e87.67.1797256969525;
        Mon, 14 Dec 2026 06:02:49 -0800 (PST)
X-Received: by 2002:a05:6512:3988:b0:5c4:ffcb:e05e with SMTP id 2adb3069b0e04-5c5189b59f4mr1403337e87.67.1797256968455;
        Mon, 14 Dec 2026 06:02:48 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d989esm11575317f8f.32.2026.12.14.06.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:47 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:43 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Ruben Hakobyan <hruben@meta.com>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v12 02/11] virtio_balloon: submit reported pages as
 individual buffers
Message-ID: <39aa33d991a37f2f6e99c5922c852dec281394e7.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ID7tXkdA15qnhGXTrcFp5092fFJEGc0DQZ5r82s3WLA_1797256970
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The virtio_balloon driver reports a scatter-gather list of free pages
to the VMM so it may discard unused pages.

For an arm64 kernel with 64 KiB pages, the default reporting and
allocation orders allow entries ranging from 2 MiB to 512 MiB. If the
report contains a sufficient number of large entries, we will end up
with a descriptor chain that represents over 4 GiB of memory. This
violates virtio spec, which says:
	Drivers MUST NOT add a descriptor chain longer than $2^{32}$ bytes in total;

Specifically, submitting $2^{32}$ or more breaks Rust-VMM.

Submit each reported page as a separate virtqueue buffer instead of one
buffer with an sg list of all pages.  This also avoids indirect
descriptor allocation (kmalloc in the reporting path).

To avoid multiple buffers causing interrupt storms, keep callbacks
disabled while we wait for an event.

TODO: as an alternative, keep using virtqueue_enable_cb_delayed
but add buffers after there's space in the ring.

Note: if the virtqueue is broken, wait_event on
virtqueue_get_buf hangs.  This is a pre-existing issue:
the old single-buffer code had the same hang.
Besides, no one removed virtio balloon with surprise removal
(which would trigger broken) anyway, no point.

Reported-by: Ruben Hakobyan <hruben@meta.com>
Tested-by: Ruben Hakobyan <hruben@meta.com>
Fixes: b0c504f15471 ("virtio-balloon: add support for providing free page reports to host")
Cc: Alexander Duyck <alexander.h.duyck@linux.intel.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <02257263433b001cd0a55a52486857df81dd4246.1793057483.git.mst@redhat.com>
---
 drivers/virtio/virtio_balloon.c | 59 +++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 14 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index b30a0ca262926..eb84ed9d93cb5 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -205,25 +205,53 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	struct virtio_balloon *vb =
 		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
 	struct virtqueue *vq = vb->reporting_vq;
-	unsigned int unused, err;
+	unsigned int i, err = 0;
 
 	/* We should always be able to add these buffers to an empty queue. */
-	err = virtqueue_add_inbuf(vq, sg, nents, vb, GFP_NOWAIT);
+	for (i = 0; i < nents; i++) {
+		struct scatterlist one;
 
-	/*
-	 * In the extremely unlikely case that something has occurred and we
-	 * are able to trigger an error we will simply display a warning
-	 * and exit without actually processing the pages.
-	 */
-	if (WARN_ON_ONCE(err))
-		return err;
+		sg_init_table(&one, 1);
+		sg_set_page(&one, sg_page(&sg[i]), sg[i].length,
+			    sg[i].offset);
+		err = virtqueue_add_inbuf(vq, &one, 1, &sg[i], GFP_NOWAIT);
 
-	virtqueue_kick(vq);
+		/*
+		 * In the extremely unlikely case that something has occurred
+		 * and we are able to trigger an error we will simply display
+		 * a warning and exit without actually processing the pages.
+		 */
+		if (WARN_ON_ONCE(err)) {
+			nents = i;
+			break;
+		}
+	}
 
-	/* When host has read buffer, this completes via balloon_ack */
-	wait_event(vb->acked, virtqueue_get_buf(vq, &unused));
+	if (nents) {
+		unsigned int unused;
 
-	return 0;
+		virtqueue_kick(vq);
+
+		/* When host has read buffer, this completes via balloon_ack. */
+		i = 0;
+		wait_event(vb->acked, ({
+			for (;;) {
+				virtqueue_disable_cb(vq);
+				while (virtqueue_get_buf(vq, &unused))
+					i++;
+
+				/* Stop waiting if device used all that we added. */
+				if (i >= nents)
+					break;
+
+				if (virtqueue_enable_cb_delayed_max(vq))
+					break;
+			}
+			i >= nents;
+		}));
+	}
+
+	return err;
 }
 
 static void set_page_pfns(struct virtio_balloon *vb,
@@ -655,8 +683,11 @@ static int init_vqs(struct virtio_balloon *vb)
 	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_FREE_PAGE_HINT))
 		vb->free_page_vq = vqs[VIRTIO_BALLOON_VQ_FREE_PAGE];
 
-	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_REPORTING))
+	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_REPORTING)) {
 		vb->reporting_vq = vqs[VIRTIO_BALLOON_VQ_REPORTING];
+		/* We re-enable callbacks after add, when we want them. */
+		virtqueue_disable_cb(vb->reporting_vq);
+	}
 
 	return 0;
 }
-- 
MST

