Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908195;
	b=3qxvUfuSRdHRb+poUbbgk1Pw30rVY0TR+zlpdFf8Ol4SV1iO4Xv8yMllEsvOhltRDxlZ
	 cVtWce0WzNZoyMrmhx593LiVcCvYbP6qDPaWILvDSIIvQLdFWrckmYZ2EuMlRQIRdEunN
	 A6ZutBvoaERYybiyh5jdgHh+3rrJRkZxk7u3kBxvDhew3rZV+dDo/oyt+3glbcfr/JSDY
	 m++vk6LGW15tj8Lmc31zm8qC1XGz4XrAz51QOCVLFNW/9E/7R4hj+9aMFagsTG9vylr9P
	 JcRT4sed11eJPRzWz3TlZUAMCeapdWjjmTTIwq8fuv6D8HUmfxUFUB4s7/m4S/nuq0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UmSA2DZKD+kX7bWqALiZW0OMr4ckQx8eiXRIg9U2SsM=;
	b=L19szQb4YIzNK/ESfnpjTYsruQeBxpo0YdmAtGmN52hMYeHket8hvSflO6+1jr5B0J9g
	 pS69VZUkgY80zTfmxGVbqC0hTj5naBhGmiLdSpVyFExu48SHWVxJi24lGmTbtEjCJI4Qd
	 FspPBIPAy8sK06XrpmVoa7jp8ES1T+bsnkeIQK1+EJbBRNsmNsk43CYVGDWIAMbOQ4igi
	 O9LETLMPzyZk3cfEPFDXY1vC5DPD6H6D21rqGu2f4P4EQ5x7gcoU74+3kFVwrRJbbpqvJ
	 VnAa9efpMjdZA9YjMb9y9J2+v/pXV1XfNSzD9QSd6i/WN1dNfTGCF+R8GbN7erM7dYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmF2xWHO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE9A606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 13:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmF2xWHO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38190551625so3271410eec.1
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 05:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908194; cv=none;
        d=google.com; s=arc-20260327;
        b=kpgclJGYQnsCz9xYYVRZF3v1e8FCGttdE/GrOFK3hNsSDcDLSNwPCy1c6F8Dxh1bW0
         AqOmip+bNhX7E9A9HjT5dlAJCfxg+/X0CP+BLxj8kap8lwxpnB1EDxRWKip2MG70AP33
         Xe7XMOaWeYt+wQEUJQpTEywQbOc0XB2iox3PJucQ840boI7JXGTkfFkrr/WBSEcjrVxZ
         HVcstdbHJbLxuyAb3X7xX2ulnyGZkryQuOeL+tukJ1aLD+q7KoHOrO/g+AUb/bSoB6xL
         eAZRH5EcnAWguBd43rjPTOo+IzlMEw5M67eiB9Xgq862zL4xfttxAFkIXzbuZQsukOBv
         VciQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UmSA2DZKD+kX7bWqALiZW0OMr4ckQx8eiXRIg9U2SsM=;
        fh=OsQ50qGJnPSXGdJmdNOnC6qmaI9sjBh9Blm90meUqog=;
        b=nctjmt4jd3QELZJa7gh3WOY8VAvJRaWvf3fVuYLE5kyvSUVgPCrPlgTd2WP9RxMLpg
         WGMu+ZmBGqY/2YmqdHXmqIb0AYMqP+1vnQUTMfdot6yEbZjuGVyZUUIXRnt23x2Ttvbt
         lOpl5zTz4VEWWXzVMonTD+ceIB8yzISdLkQ0pcxly5+nwxEhvS+iCJAh/V9mdS5Z/7Xw
         yTViYSTq+g++STxyTV0izB2fxO3ZSKbntl891MFrtlzIQ+8u444T9EjcGu8pIU7j7FQi
         FfRwSw2r3amC1i9YuhJncQoeZuRnSBo7BM3tDgiGsNPdKFS2URcdp4DcfY0fvdpHbnxb
         O8bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908194; x=1797512994; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UmSA2DZKD+kX7bWqALiZW0OMr4ckQx8eiXRIg9U2SsM=;
        b=zmF2xWHOENvn+qWigU7TtfdlXFs2WTN/E1mrOKubFVx1jRtErg9jRXmxcs+M0bGQ8q
         SNyCgtbW4M1OhPLbzNaD2ip8jnwUryR0k6Kcd4UbZrcWCExorwfWtVv5Pwb2XGyBKVMF
         pzj3ikWyw2JDFpjvnijtVQCs9BHc2nGi04hPQkHWIX8UMc/TW6kBZoyZq+5xcIW8nbSg
         8DWgrFjSy1/gbCfhPzYIHDATxmZ7WFTKnALi0nPtt+vm4LEiO/Q7noJ0xOweLh4G7N9G
         8/1oVijC61ESAuSjAIULFJ10me4vXLS/xEKCxEK6Xsygi8b9o9HybaUS7Gg8xrM9qmhw
         rosw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908194; x=1797512994;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UmSA2DZKD+kX7bWqALiZW0OMr4ckQx8eiXRIg9U2SsM=;
        b=uw6DFq1cxfMVr8Vu6PBT4fTcoXhsry8nYF+wiX+GjHh5dMUe4lt72EvFShG5zjd6j/
         Uxc96EJyaTcYa9Ci0Jf1QCwM6YatDMA1vqW3ZQ+C2k6TipmSrzXbOyqYeLntqOCdLZwk
         mARELalBI1dXaGeOLNYJuN94rO47He0saF892JJ7Fh+4UxOgB7WRY5gGoKTjcjVRwJzf
         6twbFP7q7ATIP2i/L8ruoWpac/Wp0R+o6G17Z64fefTTPEnlZYNLk/UpiIBHTPKMK/9Q
         GBHCAbUFYuqvRDfSL6pRpAUpr2j8GMNvIfXtMVpuC60rFLGZoW/LZwV4NXo2L6Kej/hP
         MELg==
X-Forwarded-Encrypted: i=1; AL+hErGfbx1lnaznx+ODxbht3ozJOUHjNDvKcKrfliPtWxisJ6AAe3Lxw77YiTVFC6TYLKzvmtKzYt9SQhgWZ6+9Kw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVoEjV3Rpgh0wiy8tdZbH/Dy1Q3/TZW5ZZO9C9mmTwnS+iNYYQ
	t4J0HAYpGrOcYjsqwT+icgUOMeCS+h1JzObo2iiF8CJYV/38szEWhSc7e/6Do6prGdtv+gu7LtW
	s3nXQJrq7/5HVR5wo5Quk8pvYzCvltEQ=
X-Gm-Gg: AZFdTZeFThqMatbaT5LbBNoc5Y+BpjQU9XS5xMxeolInPBM8c8s1LWuh6CblLSR7OR8
	tcjYBUj/BdqFT/S0tmXVjo8AqMoRpPE8QLZsJA8cl2encIwrIFSgiX1s35voivO1E7c1NmZaPQy
	EAGiI4EfhuJW9dnVZrIB4VTA3m5UXL/90e4+mfTPQ3hygs0ZKBTA4CGv600/tDsNcqAM57mQKRr
	y8mBUNYP0HRql38GpGSoK6mitGwfvuIpif7U5Al+xra4nwzRp01oAB4aZ93BDPYccrN+KkVV5Z5
	9PG1Ql08ITyfUvqeMZCdOgFe0PFq8H7WrEOi5PDLLrgT2IGFngydh18Lg5shBVcTuqqnn9dFQ2T
	b7e5U2dhlr59eVOqch0ERGCJatXEGB4JrMgKOdyfPEJDvOk8pKbRCtWu89mfjTgNFSoAzrg==
X-Received: by 2002:a05:7301:1929:b0:389:a95f:28ed with SMTP id
 5a478bee46e88-389bc560537mr5576969eec.11.1796908193678; Thu, 10 Dec 2026
 05:09:53 -0800 (PST)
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
 <20261104-panthor-fault-info-v2-v2-2-673b31f3840c@igalia.com> <20261119094846.5cc0f99a@fedora1.home>
In-Reply-To: <20261119094846.5cc0f99a@fedora1.home>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 14:09:40 +0100
X-Gm-Features: Aa3M54r-cyrjFgKZcu7MVaavXavAGQe-hSoRv7J7kwlpyo5qQP_GRj82Hg6v9lw
Message-ID: <CAH9NwWeEACOzj8De8P3+MtT9W46QqG7aWtiBo-1S5nLftkbWTA@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/panthor: Report the CS fatal errors through GROUP_GET_STATE
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Lukas Zapolskas <lukas.zapolskas@arm.com>, Paul Toadere <paul.toadere@arm.com>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>
Content-Type: text/plain; charset="UTF-8"

Hi Boris,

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
>
> Is it time for a PANTHOR_UOBJ_SET_ARRAY() helper? I know there would be
> just one user for now, but I'd rather not encourage people to hand-code
> this, and I know that some new VM_BIND use cases will require us to
> return data to the user through drm_panthor_vm_bind_op, which is passed
> as an indirect array too.
>

Yes - v3 will add PANTHOR_UOBJ_SET_ARRAY().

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
>
> We also update fatal_queues in the tiler OOM path if we get passed
> inconsistent properties. Dunno if we should set execption=OUT_OF_MEMORY
> in that case. fatal_queues is also forced "all-set" if the FW becomes
> unresponsive in the tick update path, which could qualify as
> FIRMWARE_INTERNAL_ERROR. My point being that, for any bit set in
> fatal_queues, we should probably have a valid queue->fatal.exception
> value set, even if it's not necessarily the HW telling us what went
> wrong, so the UMD doesn't have to guess.
>

Agreed. Besides the real CS_FATAL, two paths set bits:

- group_process_tiler_oom(), when growing the heap fails with
  something other than -ENOMEM. I would report
  DRM_PANTHOR_EXCEPTION_OOM there, as you suggest.

- tick_ctx_init(), which flags all queues. This is not the FW hang
  case. It runs when the VM has an unhandled fault and no CS_FATAL
  was reported.

For the second one I would not make up an exception. Lukas proposed a
group state flag, so I plan to add DRM_PANTHOR_GROUP_STATE_VM_FAULT
and leave the exception at zero. Userspace then reads the details
from VM_GET_STATE.

Would that work for you?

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
>
> I guess the fatal_queues state propagation should be done under that
> lock, otherwise we might end up with inconsistent
> fatals[]/fatal_queues values. That, or we re-order things so that
> fatals[] gets updated before the atomic_or() in
> cs_slot_process_fatal_event_locked().
>

Will be done in v3.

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
>
> As I was saying above, I was hoping we could make it so any bit set in
> fatal_queues gets a non-zero exception here, even if it's "fake". This
> way, userspace doesn't have to guess what happened when a fatal event
> is reported with no exception (is it tiler OOM handling failing? is it
> a FW hang? and there's probably more of these situations to come with
> newer gens).
>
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
>
> Should we specify that these entries only need to be considered if the
> associated bit is set in the fatal_queues field?
>

That is a good idea, and will be done in v3.

> Other than these minor things, it looks good overall.
>

Thanks for your review.

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
