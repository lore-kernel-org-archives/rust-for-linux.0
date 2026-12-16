Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436093;
	b=dWDsuts7Dz1sBrr0CzZSV/tXMm4vw+qi3j8S6SMmFcEIeCUzkbiYsk2uNKy4sVNc+JYk
	 WQDa+rKTt03QeEt132MmmSP4Hw3piqNUlKpOO0CSRN6jE31i/nKYwgOmpiS7rBjAlEzRR
	 SWUflGLX/+iUm4xO7d1Y8D7mMVx1grrjitjqgsJ2T2AQ+AoqyxojYHPG8wCsWQ21dx6KI
	 CWwK0aDjYGfoz2yCTHNy+THGXvnffbHgI/MlqK1nyZNPOFwDewQzTyOD5onAbgYhMK2oB
	 y81Ksz3kCE+ykHQ+XC90d9deojX00j59c2G9WfjsfwmVRCb3bODBjpF93w4MAVQjLSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436093;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eYbi7tz0DnfRYBhEPeK92WgSB4D2yWBeAUwxn4k2xi8=;
	b=08mwyJuo3XgaIjItU6m7FIt0j65v9mD7ZrvN8ZNdQn5oPHx94F5b151xrwXbDZJLdNqa
	 HKDqB0tJpBKboEoi/LfCDkEesKhhP0+g3T9a31+yW6tnoyiRUCIBwpL7Yhu5SPSelqNvA
	 tNOWeqbejI+tBgGsaismKj5XAk4dYeHFoHO55sTfsp1Rx2UCIi0klANSohn1yTimAml3n
	 AFhJ9zH5tsRuqmkDpRJ1UuThAHp4L7xMHBQRqcOHIBsvpc3vF8rkOn8yPZzS51ko+GUzH
	 tIQSwEKjD1soIGZZivtvtnwB7OE/RJnKDwIm9JuB8PFgqFRWVeFsVgUcdMs7X17fgPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QSaLbw3r;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F1E606A31D;
	Wed, 16 Dec 2026 15:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QSaLbw3r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797436091;
	bh=zPcF9NUwZgPMgqn8lt6CNBUh8PD7SLr+u35MFYu0dcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QSaLbw3rO9nBK3sbCV59mbHZv9enZEqbetA/Da8HHF597gtjRfHsngjBteq1SdZeC
	 M56PDpnrA/Z1itxjj365MUaIbsy+mf3oPN1aMq4UnNBGdYJvxUkQSF1KKFViWbdX9y
	 ZPXp57h1R08ccfDSU8MuFsRMvO8jQjSuY0vdGv5VghnbzYP5apKJFsmhnAhPR7DWmR
	 rd2jnKUErktF9guQrMaxv/O4kB7kNGRgqFrePLQ6Ly8nXDRRgmLUecVZ0ELosvdzWz
	 03/BnndM7VoObqgCcrAaWPvbmwG2HeaSy8Tp+asrhyIts6PK53E9nL9Xzd9JSSPn46
	 cEGkSggLD8TxQ==
Received: from laura.lan (unknown [100.64.0.215])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laura.nao)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 897D917E02C7;
	Wed, 16 Dec 2026 16:48:10 +0100 (CET)
From: Laura Nao <laura.nao@collabora.com>
To: liviu.dudau@arm.com
Cc: akash.goel@arm.com,
	aliceryhl@google.com,
	boris.brezillon@collabora.com,
	chris.diamand@arm.com,
	daniel.almeida@collabora.com,
	dri-devel@lists.freedesktop.org,
	florent.tomasin@arm.com,
	karunika.choo@arm.com,
	laura.nao@collabora.com,
	linux-kernel@vger.kernel.org,
	lukas.zapolskas@arm.com,
	rust-for-linux@vger.kernel.org,
	steven.price@arm.com
Subject: Re: [RFC PATCH 5/5] drm/panthor: Add support for FW2.0
Date: Wed, 16 Dec 2026 16:48:00 +0100
Message-Id: <20261216154800.86568-1-laura.nao@collabora.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211173508.259296-6-liviu.dudau@arm.com>
References: <20261211173508.259296-6-liviu.dudau@arm.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Liviu,

On 12/11/26 18:35, Liviu Dudau wrote:
> ...
> diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
> index 1528488f7a669..a94e1bb254e79 100644
> --- a/drivers/gpu/drm/panthor/panthor_fw.c
> +++ b/drivers/gpu/drm/panthor/panthor_fw.c
> ...
> +/**
> + * panthor_fw_alloc_ctx_syncbuf() - Allocate a context-specific sync buffer.
> + * @ptdev: Device
> + * @vm: VM for which the sync buffer is allocated.
> + * @size: size of the buffer.
> + *
> + * Newer GPU firmware uses a pool of sync blocks from where sync objects
> + * can be allocated. The blocks are of fixed sizes: each new block is
> + * double the size of the previous block, with block zero being the
> + * size of the FW page size.
> + *
> + * We use the drm_mm code to allocate addresses for sync buffers.
> + *
> + * Return: A valid pointer in case of success, an ERR_PTR() otherwise.
> + */
> +struct panthor_kernel_bo *
> +panthor_fw_alloc_ctx_syncbuf(struct panthor_device *ptdev,
> +			     struct panthor_vm *vm,
> +			     size_t size)
> +{
> +	struct panthor_fw_context *ctx;
> +	struct panthor_vm *fw_vm = panthor_fw_vm(ptdev);
> +	u32 block_size = panthor_fw_page_size(ptdev);
> +	u8 fw_type = panthor_fw_get_type(ptdev);
> +	struct panthor_kernel_bo *kbo = NULL;
> +	u32 ctx_id = panthor_vm_ctxid(vm);
> +	struct panthor_kernel_bo *buf;
> +	int ret, idx;
> +
> +	if (fw_type == 1) {
> +		buf = panthor_kernel_bo_create(ptdev, vm, size,
> +					       DRM_PANTHOR_BO_NO_MMAP,
> +					       DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
> +					       DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
> +					       false, PANTHOR_VM_KERNEL_AUTO_VA,
> +					       "Group sync objects");
> +		if (IS_ERR(buf))
> +			return buf;
> +
> +		ret = panthor_kernel_bo_vmap(buf);
> +		if (ret) {
> +			panthor_kernel_bo_destroy(buf);
> +			return ERR_PTR(ret);
> +		}
> +
> +		memset(buf->kmap, 0, size);
> +
> +		return buf;
> +	} else if (fw_type != 2)
> +		return ERR_PTR(-EINVAL);
> +
> +	ctx = panthor_fw_get_ctx_iface(ptdev, ctx_id);
> +	if (!ctx)
> +		return ERR_PTR(-EINVAL);
> +
> +	buf = kzalloc_obj(*buf);
> +	if (!buf)
> +		return ERR_PTR(-ENOMEM);
> +
> +	/* generate an offset for the sync buffer */
> +	mutex_lock(&ctx->sync_buf_lock);
> +	ret = drm_mm_insert_node_in_range(&ctx->sync_mm, &buf->va_node, size, 0, 0,
> +					  0, SZ_4G, DRM_MM_INSERT_LOW);
> +	mutex_unlock(&ctx->sync_buf_lock);
> +
> +	if (ret) {
> +		kfree(buf);
> +		drm_err(&ptdev->base, "Failed to alloc %lu address space: %d", size, ret);
> +		return ERR_PTR(ret);
> +	}
> +
> +	/* find in which bucket of sync buffers this node belongs */
> +	idx = get_syncbuf_idx(buf->va_node.start, block_size);
> +	if (idx < 0) {
> +		ret = idx;
> +		goto err_syncbuf_idx;
> +	}
> +
> +	kbo = ctx->sync_buffers[idx];
> +
> +	if (!kbo) {
> +		u32 buf_size = (1 << idx) * block_size;
> +		struct panthor_gem_object *bo;
> +
> +		kbo = panthor_kernel_bo_create(ptdev, fw_vm, buf_size,
> +					       DRM_PANTHOR_BO_NO_MMAP,
> +					       DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
> +					       DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
> +					       false, PANTHOR_VM_KERNEL_AUTO_VA,
> +					       "VM sync buffers");
> +		if (IS_ERR(kbo)) {
> +			panthor_fw_free_ctx_syncbuf(ptdev, vm, buf);
> +			return ERR_CAST(kbo);
> +		}
> +
> +		ret = panthor_kernel_bo_vmap(kbo);
> +		if (ret) {
> +			panthor_kernel_bo_destroy(kbo);
> +			goto err_syncbuf_idx;
> +		}
> +
> +		memset(kbo->kmap, 0, buf_size);
> +		bo = to_panthor_bo(kbo->obj);
> +		dma_sync_sgtable_for_device(ptdev->base.dev, bo->dmap.sgt, DMA_TO_DEVICE);
> +		ctx->sync_buffers[idx] = kbo;
> +
> +		if (fw_type == 2) {
> +			/* Update FW2.0 about the new blocks */
> +			struct panthor_fw_ctx_input_iface *ctx_input = ctx->bo->kmap;
> +
> +			ctx_input->sync_buf_n[idx] = panthor_kernel_bo_gpuva(kbo);
> +			ctx_input->sync_blk_count += (1 << idx);
> +		}
> +	}
> +
> +	buf->kmap = kbo->kmap + (buf->va_node.start - ((1UL << idx) - 1) * block_size);
> +	return buf;
> +
> +err_syncbuf_idx:
> +	panthor_fw_free_ctx_syncbuf(ptdev, vm, buf);
> +	return ERR_PTR(ret);
> +}
> +

On FWv2, panthor_fw_alloc_ctx_syncbuf() reserves a va_node from         
ctx->sync_mm. That range is backed by context sync buffers created in   
the FW VM and cached in ctx->sync_buffers[idx] (nothing is mapped on the 
group's VM). However, panthor_queue_get_syncwait_obj()  still looks the 
address up in the group's VM (panthor_vm_get_bo_for_va(group->vm,...)) 
so it doesn't return a BO. As a consequence,
panthor_queue_eval_syncwait() returns -EINVAL. sync_upd_work() will     
print a warning but it will still unblock the queue.                    
                                                                        
Running panthor_group is probably not enough to trigger this, as        
group_submit doesn't block on a SYNC_WAIT.                              
                                                                        
We probably need a way to look the address up in ctx->sync_buffers for  
FWv2, keeping the user VM lookup for ordinary user BOs.

> ...
> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
> index aa32820f97819..0d7abf33efbdf 100644
> --- a/drivers/gpu/drm/panthor/panthor_sched.c
> +++ b/drivers/gpu/drm/panthor/panthor_sched.c
> ...
> @@ -1979,8 +2192,28 @@ group_unbind_locked(struct panthor_group *group)
>  	if (cancel_work(&group->tiler_oom_work))
>  		group_put(group);
>  
> -	for (u32 i = 0; i < group->queue_count; i++)
> +	for (u32 i = 0; i < group->queue_count; i++) {
> +		struct panthor_queue *queue = group->queues[i];
> +
> +		if (fw_type == 2) {
> +			queue->insert = queue->iface.input->insert;
> +			queue->extract = queue->iface.output->extract;
> +			queue->iface.input = NULL;
> +			queue->iface.output = NULL;
> +		}
>  		group->queues[i]->doorbell_id = -1;
> +	}
> +
> +	if (fw_type == 2) {
> +		panthor_kernel_bo_destroy(group->protm_suspend_hw_buf);
> +		group->protm_suspend_hw_buf = NULL;
> +		panthor_kernel_bo_destroy(group->suspend_hw_buf);
> +		group->suspend_hw_buf = NULL;
> +	}
> +	panthor_kernel_bo_destroy(group->protm_suspend_buf);
> +	group->protm_suspend_buf = NULL;
> +	panthor_kernel_bo_destroy(group->suspend_buf);
> +	group->suspend_buf = NULL;

suspend_buf/protm_suspend_buf are now created on group bind and 
destroyed on group unbind, regardless of the FW version. I wonder if we 
should keep the previous behavior for FWv1 (allocate at group creation, 
destroy on group release). Otherwise, when the group is suspended and 
unbound, the group's state saved in the buffer is destroyed and on 
resume the FW restores from a newly allocated buffer. Am I missing 
something?

> ...  
>  int panthor_sched_init(struct panthor_device *ptdev)
>  {
> -	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
> -	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, 0);
> -	struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, 0, 0);
>  	struct panthor_scheduler *sched;
>  	u32 gpu_as_count, num_groups;
>  	int prio, ret;
> @@ -4102,10 +4375,11 @@ int panthor_sched_init(struct panthor_device *ptdev)
>  	if (!sched)
>  		return -ENOMEM;
>  
> -	/* The highest bit in JOB_INT_* is reserved for globabl IRQs. That
> -	 * leaves 31 bits for CSG IRQs, hence the MAX_CSGS clamp here.
> +	/* For now we clamp the maximum number of groups to MAX_CSGS, even
> +	 * if the firmware supports more groups, to keep backwards
> +	 * compatibility with user space.
>  	 */
> -	num_groups = min_t(u32, MAX_CSGS, glb_iface->control->group_num);
> +	num_groups = min_t(u32, MAX_CSGS, panthor_fw_get_num_groups(ptdev));
>

Wrt scheduling on FWv2, I wonder whether we could simplify things a bit.
If I understand correctly, FWv2 can handle many more groups at a time 
than FWv1 so it doesn't require the same tick logic. The implementation
here still limits the scheduler to 16 CSG slots/31 CSG interfaces and 
keeps the tick. Given FWv2's higher limit, would it make sense to raise 
these limits and simply fail group creation when slots run out? and 
reintroduce the tick logic later if more groups are needed.
Groups could then stay bound to a CSG for their whole lifetime (programmed
on creation/freed on destruction), and submission would just be writing 
the ring buffer and ringing the doorbell.

Other parts would need adjusting (e.g. suspend/resume, AS ID limit) and 
I may be missing other constraints, but this could give a simpler 
implementation that delegates scheduling to the FW. Would this be 
feasible as a simpler first iteration?

Best,

Laura
