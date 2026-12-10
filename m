Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912434;
	b=RGtvALCUCxRmVFSvauyf5ODwvrOIoyP5FxpkPKRptxzTpsqYxy4Y/2KIkf/bFvFFYYsU
	 vgtHi9XY4R424oHZByMbvgWfnFAT6g9lqyaXpHve6QWu5qTLxw/cOHfMQoozmJ7ykLrHX
	 8+ab9XXf5UfWHQHcu4Y2VlKISuZHnSvximYpy2R+UKnJWRDh9ZH6moW04dHX2BsFDmYEy
	 1nNP1AjahxFEFBHCsJAwxBv+gaahaypQt3LZJOuKwHD4dD+UbNRGA/43KinGbX4efpEgL
	 eu9k+R4EUewcqZf0QHVoU4Gqd80/O44InF0stfsJ1KBn7lWhHjtmq/LnY3N7OIUEgzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912434;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=a5DnIeLKXgFr5VNpl7ucG2kajh7LzFwmwFsfo5QV8Mo=;
	b=G/ldSONEplqbWx9Vi0c7bjT2uZDMxBcQ4NNoPReh8P2PGszEPGVlgYbJs3S38XXob/WP
	 VC/wYybXnCuCbQm6QgZxsnWajwffVftup2xZL1bB76Ta+j+3tQb9TGG7TfInhLmVsdMCU
	 y4xo74zRbOSeOVBr5B7i7NMtb0vYS0tAmlWWwhZIKwZdaj20r1VUXylp5pfe0T1QK2iYw
	 fEFOFmyzsRWOqUTmMFYBtD0GrtslSJxaMEBoehgZdiZ1S+Zu4x7qnAlSqxA46/jTLK1ed
	 2FZmYL/pyVX+yJUADRc6tlCtX9q5NQuGoAML+XZ4gPHRqfJJtwc+616pgpxVTHRj1JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Eldd0V4f;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5AD606A32F;
	Thu, 10 Dec 2026 14:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Eldd0V4f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796912432;
	bh=bGPP/O9eTXiqG3LxxJ1Q9Dco6Q8fNmLphaDUPsSh4N0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=Eldd0V4fcPR53UCmLe5b/yaBreeIE8BiftHD2iJN+AQX7ASrkDAZEPP8A7MXYd7wS
	 FwV/AbHyAkTVr9eGoJm02hYi+az/m4e0V1woZTT44WCFII6Za3Ks9IKYISw1AxVWQ2
	 Hn7L86Zj+VsF+G6W1nxnwQg8aiaIwvqx5EgUlMFwYR+tRc6nMWv7UDlFhq/vG5uN/X
	 qL8+Z9GhjBXPVl6aQ7Ca9eRBhtJvXhAOQ8sxaMFoY2Uz6TOi0peaJr66Y8RRCvreGs
	 0kpWZKEJAJwXdKotQpEF8F7NWH2PmwjpCjoP+BVuPUkMV/hAAc/R7NUKjAeKw9nvoQ
	 bBCTKwfuSQirA==
Received: from fedora-25.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CF26817E0564;
	Thu, 10 Dec 2026 15:20:31 +0100 (CET)
Date: Thu, 10 Dec 2026 15:20:24 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Daniel Almeida
 <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, Lukas
 Zapolskas <lukas.zapolskas@arm.com>, Paul Toadere <paul.toadere@arm.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>
Subject: Re: [PATCH v2 2/3] drm/panthor: Report the CS fatal errors through
 GROUP_GET_STATE
Message-ID: <20261210152024.381df1e3@fedora-25.home>
In-Reply-To: <CAH9NwWeEACOzj8De8P3+MtT9W46QqG7aWtiBo-1S5nLftkbWTA@mail.gmail.com>
References: <20261104-panthor-fault-info-v2-v2-0-673b31f3840c@igalia.com>
	<20261104-panthor-fault-info-v2-v2-2-673b31f3840c@igalia.com>
	<20261119094846.5cc0f99a@fedora1.home>
	<CAH9NwWeEACOzj8De8P3+MtT9W46QqG7aWtiBo-1S5nLftkbWTA@mail.gmail.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 14:09:40 +0100
Christian Gmeiner <christian.gmeiner@gmail.com> wrote:

> > > @@ -1412,10 +1421,20 @@ cs_slot_process_fatal_event_locked(struct panthor_device *ptdev,
> > >       info = cs_iface->output->fatal_info;
> > >
> > >       if (group) {
> > > +             struct panthor_queue *queue = cs_id < group->queue_count ?
> > > +                                           group->queues[cs_id] : NULL;
> > > +
> > >               drm_warn(&ptdev->base, "CS_FATAL: pid=%d, comm=%s\n",
> > >                        group->task_info.pid, group->task_info.comm);
> > >
> > >               atomic_or(BIT(cs_id), &group->fatal_queues);  
> >
> > We also update fatal_queues in the tiler OOM path if we get passed
> > inconsistent properties. Dunno if we should set execption=OUT_OF_MEMORY
> > in that case. fatal_queues is also forced "all-set" if the FW becomes
> > unresponsive in the tick update path, which could qualify as
> > FIRMWARE_INTERNAL_ERROR. My point being that, for any bit set in
> > fatal_queues, we should probably have a valid queue->fatal.exception
> > value set, even if it's not necessarily the HW telling us what went
> > wrong, so the UMD doesn't have to guess.
> >  
> 
> Agreed. Besides the real CS_FATAL, two paths set bits:
> 
> - group_process_tiler_oom(), when growing the heap fails with
>   something other than -ENOMEM. I would report
>   DRM_PANTHOR_EXCEPTION_OOM there, as you suggest.
> 
> - tick_ctx_init(), which flags all queues. This is not the FW hang
>   case. It runs when the VM has an unhandled fault and no CS_FATAL
>   was reported.
> 
> For the second one I would not make up an exception. Lukas proposed a
> group state flag, so I plan to add DRM_PANTHOR_GROUP_STATE_VM_FAULT
> and leave the exception at zero. Userspace then reads the details
> from VM_GET_STATE.
> 
> Would that work for you?

Yep, that works too.
