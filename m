Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908429;
	b=F3L2X1uYdgx77ifjMJkHysQjSDEiBDyloYgx4vCC+sF5YbxycyNH/+S5Gwcx/BN5guYh
	 0VHUyCZnQ0wcAWDx5dpFLmP0Jc4BRkilpgjYBDqcx1JLplDzvxgV0plGwHXNBvAdbVMZR
	 1+w1IXouO7n2DFaud0b7y/S5z3you6sUTGT6tkHjqAlVd1qUjcacQlgzadN/0/txxxYO+
	 Q0PvZiFz80tOEOO+FjVCJUkxl5cCw5o3Yz9FksvPe2bG3rTHKfowiNFFrZOHcVsj9JEfA
	 2vbbm2xhJPCn+qXX7s/eeMoy2dobTHFGQdC2SfiFqh2HOnxz+wR2nV1nrxp6/+iDkYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Mm0UZUg7FSid0uCe3p3ohLDoFJ16U0vO2SuZam64Bec=;
	b=mp6xXOVg09GkzY1rcdD2WAY08DrlJyzP+z4lFw8U8o3gH4LCsanwRMDjI6uJEZLG3X7w
	 mk6UDMHpBiw/rvNqiLyY0ZNxVGTYoEJvvfQmulYlsbfFsozT8fK5Cn7cGTfA1hyDdJbXm
	 bk4Oi9IPLfxENQ0KvYEcLCSKpfnpL0yOFUEn0eIR6wh0eBd9RWIGRXHQksx/w4PnMweIz
	 rA9FmOCqyONx1Zfaalvc2Ru1oToFVEUcZjTGhrQa26vPpwBRiikkflK0Lo9I6mppAbiER
	 xtLfU0pCFd+RRq6s3NRqagyEfFAuIMpiJOk5Nv7KUUHJXAi/VRU0ksIcM2P6fwBxcNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OJ/tyVlZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57F2606A33C
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 13:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57F2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJ/tyVlZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so3353235eec.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 05:13:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908428; cv=none;
        d=google.com; s=arc-20260327;
        b=cWp7BVxp8VG28ZNbw8iZv7oZrdS2LZt7yxxs5nZ+9Lu/8qkNHWyyRE5ycLM9NWqIi+
         /X2BnvQ/JrfypbFi2Z7ZJCeYZKOTXaLESoPCp8CqLFAQ3mgPa4rSO3PrUkCCp2husrtE
         /T9wPaIJlnWpXBpVz1XO9zKyppR5d+AbwWkooagS5j1Z9qRDBV/2A1hua10PI7OgohxK
         7GB7yrSbE+zmoJdTVQCnoEPH2xKYMqhLJ4vuaDw8n60YQ1MJ34vKnmWWqOf2c+5YXD9v
         7OCFTjIa71fiXS2hCddhvkGO/LIXOYudeouPBBITEavEWbLpgz5PpST9xfOD5O4Jc/lv
         oBRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Mm0UZUg7FSid0uCe3p3ohLDoFJ16U0vO2SuZam64Bec=;
        fh=AgAfixVhb457PF0gfeXJ8xVwZW27xvkggIuLvP8gJpY=;
        b=hFddbqRuiQEYpEVbtuELUjtEDeu19oj3RqOp1kt3nl6arTQUlR6gn0miuiYiOH4D3U
         7DnmlQLrCP7v215YLQkYZxgW1AWJvGdhbKYOERsiNNFWH+g+q/xGhYFfgFHyk+PRpYuH
         qV2vSc9Bi+L7zflFBKn4+hrlXYy5sjzSQ8BQGkZwy9ie+GKd6c528/3VfXQJgUufdRjg
         u+odXnPHOR0zMvhiyEKSGg8MOEql8ivx4GS1gTELvsByVucBCTpmAQ19HjXq5jA0+HrH
         r3tQPTySyKsKZqianFa8dGp5x5EDAQXv0MJ/TqpGxWVRIIpIZqag+CGQW2sxZE+RFOV5
         v9dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908428; x=1797513228; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mm0UZUg7FSid0uCe3p3ohLDoFJ16U0vO2SuZam64Bec=;
        b=OJ/tyVlZoEB5qs0OUfG1T6XAMPsv3w0i+s63+wsqjRoTWc4i9afiuh0MNjcrn2FrTw
         WqFTTM1FPBW4WzGuxf2VGU3YUwfSEAEj4Znw57wyrBfYGVKPZCI+v6yLI9/4V2sUKllh
         Q6lPLcEL6CdQARtWLMNfRb1/O61i5VE4HjpFoS8mSXcp6v6hOwba1Y4wKv07CMC/MwC6
         3Ft4y6dFykxbLDj6wzQ0OD0m/WVO3A7hLq2DZoMcgVL1P7moh3F2VZ6ODXlzpzzjrcfD
         MlKgtTxzikJrgYVtxB9RvQfSAzuOinX8PDYmZgGwIQAM8h9QJSAPOVdgAIez7vETisMA
         vGbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908428; x=1797513228;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mm0UZUg7FSid0uCe3p3ohLDoFJ16U0vO2SuZam64Bec=;
        b=TjS5U2VIgDzGJW3EH4SgVACBqm3UZtRJHRZ+Ry913R5dv63arZ5xyngi6m2mEL+nCU
         T9A19BxIP9KPez6WDhChHqW7jSdaiHXqPMj81sFFJNlEEuYJE97tXsOnM9NdhGcgv1SM
         Q8ME+BeKvY6MYsir4qL+GFbghv0TibnUwGZ9o2yTrmTrg7BTquxOZJMteWYgXfM15A2i
         GBqyKm4v1AawRS7D4v+u6sR+ppKi8HXErlNeGz7wAQv80SY6WCLtydEYxtL8S4FEz+Dw
         JSrcWqalVFiA3ndBbNtBfHixCmEHTGe2VxZr9zGEOIZnMXaaXoojEcV+qNw/1mH+PsW+
         KfGg==
X-Forwarded-Encrypted: i=1; AL+hErFfa2mJYTDT8gestci9gD3FoBxrrdI9QOCIEmqUYmvCRQlyHDFyA1zZz9lWuSKIN+gUJROI7Am3msjhb6cL0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXttDdWFpc7Cg8bXIORi/UxFP2YIclgmMqJQiHRPtXlxbwoljn
	LLAlR7YkH7/Jj913hBqEHaNBIVWDYRks+/Ad19PBjJmEWgwJB2mwmC19lDZwBNSBdJ37nQf+fsu
	U+pTJLaqNWlXAMk3wddD3b4X1osIl3Jo=
X-Gm-Gg: AZFdTZd7Jc1lDLPQmqZG2CGFWm3Evv7zo+avrJJwLrh3usOcj79a/Uy0G/2Qb0WJKEH
	Rv6RffPyY+CWmCStYRpTxeFKNaKrmzUSJBui1+/4dB7CZyeKyWco0CuI0RWfi4RFtr4qfR4/5FT
	MOmy+1mcnrGunoaf9fmvgx/rSWVLZsv5e2TCfpl0ms19PBNcGtaydL2csp+O3amdlKfZHNF9Ncl
	5mPT7jImTC9ZOdadOHvQb/2P+G6HXb2ZgI9oDNoJAlGpMI+aJIKMcTKg7GWW+IjM+VjJyAHt4LV
	phEQtzD2X+BkAn8HwF+CcfP9RbonDp/DFpRtuNhf2eUfPFIdrfxCjGr82Ll3Xh21O8XjzfyMag/
	CB0Kvd1KcmNf6INZQqc8RNzSj3LlYGwLnRFTwsQxxVSa5OpRDrJAfNeAzKv8i6ropprELGQ==
X-Received: by 2002:a05:7300:1c1a:b0:387:474a:c46c with SMTP id
 5a478bee46e88-389bc32a70emr5731011eec.12.1796908427723; Thu, 10 Dec 2026
 05:13:47 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104-panthor-fault-info-v2-v2-0-673b31f3840c@igalia.com>
 <20261104-panthor-fault-info-v2-v2-2-673b31f3840c@igalia.com> <ntuhvyil3asuqou24m7ocj4riji5inrcn3jy47j4vohkrtpecj@e3vd2npna7cm>
In-Reply-To: <ntuhvyil3asuqou24m7ocj4riji5inrcn3jy47j4vohkrtpecj@e3vd2npna7cm>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 14:13:35 +0100
X-Gm-Features: Aa3M54rLdp4Kyzxv9a_IPcA7AQuH93whhS_d7h1ss1gvlC0ziR8TTBmOUR2ufOg
Message-ID: <CAH9NwWeofFiy+=kQsbyPrDudEXecDYP401Xdx7UN2PycANjCng@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/panthor: Report the CS fatal errors through GROUP_GET_STATE
To: Lukas Zapolskas <lukas.zapolskas@arm.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>, Steven Price <steven.price@arm.com>, 
	Liviu Dudau <liviu.dudau@arm.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Paul Toadere <paul.toadere@arm.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Christian Gmeiner <cgmeiner@igalia.com>
Content-Type: text/plain; charset="UTF-8"

Hi Lukas,

Thanks for the review.

>
> On Wed, Nov 04, 2026 at 08:52:40AM +0100, Christian Gmeiner wrote:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > Keep the raw CS_FATAL and CS_FATAL_INFO in the queue that hit them and
> > return them through GROUP_GET_STATE in an array indexed by queue.
> > Userspace decodes the values. No memory is allocated in the fatal path.
> >
> > A queue stops at its first fatal error, so one slot per queue is
> > enough. The slot is a struct drm_panthor_queue_fatal, which is the uAPI
> > struct, so the ioctl can copy it with one assignment. The CS_FATAL
> > event handler writes the slot under events_lock. The ioctl reads it
> > under the same lock. The slot is never cleared, so the values can be
> > read again after the call.
> >
> > The ioctl copies the slots of all queues to a stack array while the
> > locks are held and copies them to userspace after the locks are
> > dropped. It fills at most one entry per queue of the group and leaves
> > the rest of the user array untouched.
> >
> > A queue can be flagged in fatal_queues without a CS_FATAL, for example
> > when the group was killed by a VM fault. Its entry then has a zero
> > exception. The VM fault itself is available through VM_GET_STATE.
>
> From the caller's perspective, how do they discover that there is a VM
> fault and call VM_GET_STATE? Would they have to go through all of the
> fatal fault structs and check none of them have been populated with
> fault information?
>

With v2, yes. Userspace has to call VM_GET_STATE for every lost group
and check for a non-zero status. That works, but it is a guess.

> I wonder if it would make sense to add a new flag (something like
> DRM_PANTHOR_GROUP_VM_FAULT) to indicate that the group was killed by
> a VM fault instead, since for that case, DRM_PANTHOR_GROUP_STATE_FATAL_FAULT
> doesn't sound fully correct.
>

I like that. For v3 I plan to add DRM_PANTHOR_GROUP_STATE_VM_FAULT.
The scheduler sets it in tick_ctx_init(), where it flags all queues of
a group because the VM has an unhandled fault and no CS_FATAL was
reported. Userspace then knows that the details are in VM_GET_STATE.

DRM_PANTHOR_GROUP_STATE_FATAL_FAULT and fatal_queues would stay set in
that case, as they are today. Mesa's Gallium driver only treats a
group as lost if FATAL_FAULT or TIMEDOUT is set. With only the new
flag it would report no reset after a VM fault. So the new flag is
set in addition, not instead. Is that fine for you?

This also touches on a comment from Boris. He asked for a non-zero
exception for every bit in fatal_queues. With the flag, the VM fault
case would be the one exception to that.

> >
> > Old userspace that passes the shorter struct still works, the DRM core
> > zero-fills the missing tail. A zero count skips the array.
> >
> > Link: https://lore.kernel.org/r/20251215115457.2137485-3-lukas.zapolskas@arm.com
> > Link: https://lore.kernel.org/r/20251215115457.2137485-6-lukas.zapolskas@arm.com
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> > ---
> >  drivers/gpu/drm/panthor/panthor_drv.c   | 20 ++++++++++++++++++--
> >  drivers/gpu/drm/panthor/panthor_sched.c | 32 +++++++++++++++++++++++++++++++-
> >  drivers/gpu/drm/panthor/panthor_sched.h |  5 ++++-
> >  include/uapi/drm/panthor_drm.h          | 30 ++++++++++++++++++++++++++++++
> >  4 files changed, 83 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> > index 7572cd7d6423..fb5fdf848dec 100644
> > --- a/drivers/gpu/drm/panthor/panthor_drv.c
> > +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> > @@ -181,7 +181,8 @@ panthor_get_uobj_array(const struct drm_panthor_obj_array *in, u32 min_stride,
> >                PANTHOR_UOBJ_DECL(struct drm_panthor_queue_submit, syncs), \
> >                PANTHOR_UOBJ_DECL(struct drm_panthor_queue_create, ringbuf_size), \
> >                PANTHOR_UOBJ_DECL(struct drm_panthor_vm_bind_op, syncs), \
> > -              PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size))
> > +              PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size), \
> > +              PANTHOR_UOBJ_DECL(struct drm_panthor_queue_fatal, exception_info))
> >
> >  /**
> >   * PANTHOR_UOBJ_SET() - Copy a kernel object to a user object.
> > @@ -1254,10 +1255,25 @@ static int panthor_ioctl_group_create(struct drm_device *ddev, void *data,
> >  static int panthor_ioctl_group_get_state(struct drm_device *ddev, void *data,
> >                                        struct drm_file *file)
> >  {
> > +     struct drm_panthor_queue_fatal fatals[MAX_CS_PER_CSG];
> >       struct panthor_file *pfile = file->driver_priv;
> >       struct drm_panthor_group_get_state *args = data;
> > +     u64 usr_ptr = args->queue_fatals.array;
> > +     u32 stride = args->queue_fatals.stride;
> > +     u32 count;
> > +     int ret;
> >
> > -     return panthor_group_get_state(pfile, args);
> > +     ret = panthor_group_get_state(pfile, args, fatals, &count);
> > +     if (ret)
> > +             return ret;
> > +
> > +     for (u32 i = 0; i < count; i++) {
> > +             ret = PANTHOR_UOBJ_SET(usr_ptr + (u64)i * stride, stride, fatals[i]);
> > +             if (ret)
> > +                     return ret;
> > +     }
> > +
> > +     return 0;
> >  }
> >
> >  static int panthor_ioctl_tiler_heap_create(struct drm_device *ddev, void *data,
> > diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
> > index a343c5180e01..40400b2e4551 100644
> > --- a/drivers/gpu/drm/panthor/panthor_sched.c
> > +++ b/drivers/gpu/drm/panthor/panthor_sched.c
> > @@ -485,6 +485,15 @@ struct panthor_queue {
> >               /** @profiling.seqno: Index of the next available profiling information slot. */
> >               u32 seqno;
> >       } profiling;
> > +
> > +     /**
> > +      * @fatal: Last CS_FATAL reported on this queue.
> > +      *
> > +      * Never cleared, a later CS_FATAL overwrites it. A zero exception
> > +      * means no CS_FATAL was reported. Protected by
> > +      * panthor_scheduler::events_lock.
> > +      */
> > +     struct drm_panthor_queue_fatal fatal;
> >  };
> >
> >  /**
> > @@ -1412,10 +1421,20 @@ cs_slot_process_fatal_event_locked(struct panthor_device *ptdev,
> >       info = cs_iface->output->fatal_info;
> >
> >       if (group) {
> > +             struct panthor_queue *queue = cs_id < group->queue_count ?
> > +                                           group->queues[cs_id] : NULL;
> > +
> >               drm_warn(&ptdev->base, "CS_FATAL: pid=%d, comm=%s\n",
> >                        group->task_info.pid, group->task_info.comm);
> >
> >               atomic_or(BIT(cs_id), &group->fatal_queues);
> > +
> > +             if (queue) {
> > +                     queue->fatal = (struct drm_panthor_queue_fatal){
> > +                             .exception = fatal,
> > +                             .exception_info = info,
> > +                     };
> > +             }
> >       }
> >
> >       if (CS_EXCEPTION_TYPE(fatal) == DRM_PANTHOR_EXCEPTION_CS_UNRECOVERABLE) {
> > @@ -3818,8 +3837,11 @@ static struct panthor_group *group_from_handle(struct panthor_group_pool *pool,
> >  }
> >
> >  int panthor_group_get_state(struct panthor_file *pfile,
> > -                         struct drm_panthor_group_get_state *get_state)
> > +                         struct drm_panthor_group_get_state *get_state,
> > +                         struct drm_panthor_queue_fatal *fatals,
> > +                         u32 *fatal_count)
> >  {
> > +     struct drm_panthor_obj_array queue_fatals = get_state->queue_fatals;
> >       struct panthor_group_pool *gpool = pfile->groups;
> >       struct panthor_device *ptdev = pfile->ptdev;
> >       struct panthor_scheduler *sched = ptdev->scheduler;
> > @@ -3833,6 +3855,9 @@ int panthor_group_get_state(struct panthor_file *pfile,
> >               return -EINVAL;
> >
> >       memset(get_state, 0, sizeof(*get_state));
> > +     get_state->queue_fatals = queue_fatals;
> > +
> > +     *fatal_count = min(queue_fatals.count, group->queue_count);
> >
> >       mutex_lock(&sched->lock);
> >       if (atomic_read(&group->timedout))
> > @@ -3844,6 +3869,11 @@ int panthor_group_get_state(struct panthor_file *pfile,
> >
> >       if (group->innocent)
> >               get_state->state |= DRM_PANTHOR_GROUP_STATE_INNOCENT;
> > +
> > +     scoped_guard(spinlock, &sched->events_lock) {
> > +             for (u32 i = 0; i < *fatal_count; i++)
> > +                     fatals[i] = group->queues[i]->fatal;
> > +     }
> >       mutex_unlock(&sched->lock);
> >
> >       group_put(group);
> > diff --git a/drivers/gpu/drm/panthor/panthor_sched.h b/drivers/gpu/drm/panthor/panthor_sched.h
> > index d87cbdba4d40..dd3d31c06cf1 100644
> > --- a/drivers/gpu/drm/panthor/panthor_sched.h
> > +++ b/drivers/gpu/drm/panthor/panthor_sched.h
> > @@ -14,6 +14,7 @@ struct drm_minor;
> >  struct drm_panthor_group_create;
> >  struct drm_panthor_queue_create;
> >  struct drm_panthor_group_get_state;
> > +struct drm_panthor_queue_fatal;
> >  struct drm_panthor_queue_submit;
> >  struct panthor_device;
> >  struct panthor_file;
> > @@ -26,7 +27,9 @@ int panthor_group_create(struct panthor_file *pfile,
> >                        u64 drm_client_id);
> >  int panthor_group_destroy(struct panthor_file *pfile, u32 group_handle);
> >  int panthor_group_get_state(struct panthor_file *pfile,
> > -                         struct drm_panthor_group_get_state *get_state);
> > +                         struct drm_panthor_group_get_state *get_state,
> > +                         struct drm_panthor_queue_fatal *fatals,
> > +                         u32 *fatal_count);
> >
> >  struct drm_sched_job *
> >  panthor_job_create(struct panthor_file *pfile,
> > diff --git a/include/uapi/drm/panthor_drm.h b/include/uapi/drm/panthor_drm.h
> > index 85e197d7a528..c9a681762b96 100644
> > --- a/include/uapi/drm/panthor_drm.h
> > +++ b/include/uapi/drm/panthor_drm.h
> > @@ -1072,6 +1072,27 @@ enum drm_panthor_group_state_flags {
> >       DRM_PANTHOR_GROUP_STATE_INNOCENT = 1 << 2,
> >  };
> >
> > +/**
> > + * struct drm_panthor_queue_fatal - Fatal error of a single queue.
> > + */
> > +struct drm_panthor_queue_fatal {
> > +     /**
> > +      * @exception: Raw CS_FATAL value.
> > +      *
> > +      * Zero if no CS_FATAL was reported on this queue. A queue can be
> > +      * flagged in drm_panthor_group_get_state::fatal_queues without a
> > +      * CS_FATAL, for instance when the group was killed by a VM fault.
> > +      * A later CS_FATAL overwrites the previous one.
> > +      */
> > +     __u32 exception;
> > +
> > +     /** @pad: Will be zero on return. */
> > +     __u32 pad;
> > +
> > +     /** @exception_info: Raw CS_FATAL_INFO value, valid if @exception is non-zero. */
> > +     __u64 exception_info;
> > +};
> > +
> >  /**
> >   * struct drm_panthor_group_get_state - Arguments passed to DRM_IOCTL_PANTHOR_GROUP_GET_STATE
> >   *
> > @@ -1093,6 +1114,15 @@ struct drm_panthor_group_get_state {
> >
> >       /** @pad: MBZ */
> >       __u32 pad;
> > +
> > +     /**
> > +      * @queue_fatals: Array of struct drm_panthor_queue_fatal, indexed by queue.
> > +      *
> > +      * Entry N describes the queue at index N of the group creation array.
> > +      * The driver fills at most as many entries as the group has queues and
> > +      * leaves the rest untouched. A zero count skips the array.
> > +      */
> > +     struct drm_panthor_obj_array queue_fatals;
> >  };
> >
> >  /**
> >
> > --
> > 2.56.0
> >



-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
