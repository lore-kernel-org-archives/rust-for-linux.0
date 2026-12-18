Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584484;
	b=44Q7SQMvejkg7Tv/BBXCvQTOFY9Ofj9u4DHGtpWnvtNvjtYeHCN/y+Ukfw5K23T4xGnM
	 OHIfYAFWlB3jvD3WirTloSjw3+5n22FLVcV1qnEqK0dBSBZYvirSt6HDQSWBgUvyEsAhA
	 /+1xtAqCBEWk+KNgflbCFkYOGHbDUhEm8IMzh+gaNGGdzDVO8kAjygrvI/arxUJIjJz1S
	 HEUPBi/WJOTZ7Um4OxOVF0DQGonW1S6veDVNZre9DM2GZ8NmCAH+5ZYa4ggS8JuueVKhn
	 kGFkTgShz8Lu4l/WrEg7IisJy11cLKH9M352E6k18CWmJVfPueyIXFLqpa2sERsQXcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AADQWEv1ZMqSW9bt7xIb3JL6kQCtGDJ5SgiCdst6AUw=;
	b=4lZ0XVNBB91IRhAA3ehlaKDT/G86LdzJB2NpV9s9LoE/9SI1IRVrU3xEPFCDKpwMFjIM
	 /7FkeMl86pmKC8mj1hAAcSxJF7ZKK6xo1pQn4wuLeKLuuKWmeFao4yKOaqkftp3dlZlIY
	 alMd8ffjjzteC62MiOL9s6pW68xMv7GRp/8zEcd33aJbP345YPlxLNfiUohcA5Ubg8PTL
	 TsjeeF2DP3EjXE4G3IO3Q8oo01LsQ1cgRTJt7iuMFa9ixpGFdKsL7kpLF+Ry5aswNyn7v
	 W+5Ja55AxLuiEJpNeya+yHQ1uloi9MI4Z/drX+qxWjFBU9FUo3t6CSVpG/JQuhCW2Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KI6flNZn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F86606A32D
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 09:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F86606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KI6flNZn
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c56afafd76so417936e87.0
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 01:01:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797584482; cv=none;
        d=google.com; s=arc-20260327;
        b=lRZ2QH03bZwO4g+SIlqtocYfzPzIkCzmX+6j+68RBA34oSu/uKtQneq6IjW4BMhcyY
         h3303FVIKl10PDIYfOOZUvNInW5qkCxWfUC04t7XzdmsKnyvIzpSSH/1sOBEc8PdyXbR
         BrWnqIJINaWU2EN43BrXynTq3FeFAiF29bd8hesHscXiX9oZs8VNcUOlTb1GjHZxNE9L
         OWWXiEIPR2Lhr+jEYquyGpQZ2vH5O8i8O/viSHZ1RCHJRwXIak22oZrgeWVTveteqhnL
         WVvhXfc6xE5eKuGmxEF/7U+rbLMKKgiC0+ma7SCH6IPL0ctRw9VYFvXSeESVuQQIdqKT
         UMrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AADQWEv1ZMqSW9bt7xIb3JL6kQCtGDJ5SgiCdst6AUw=;
        fh=asWgXYcdnTX1l8gBPuD/rTwttO8iCkWn7E1NJdEvnQQ=;
        b=KEVJJZP+XhLvwzgc5RZMbI2ZjZzDCHc+BlVu97pHMBqSodwWiy5P3JDD7uuqCqB6l3
         3Pvw2s4nP/e5IUVWywBVRRDtMIEH4LR0B4KxF99QSK62Y8GAmVTE78B1yjgLfXH2PXQ+
         sLddvzYP9PngAyQrp5MDgIMkqcwAi1TlZRiztv6WIp/zay7u9oQ7Y/t9odM8xwIOk/G1
         2wRHklDElDXNDMiXcSaI/Q2uQEgljBbi/R3J+8geldt6UqZ3b4/ZskBl5cDJXF6VloLY
         bsgVdD1K2bXc9Uxw9rHRP8wOBmC9D30gJeYmfEjX4NTcbinAit22WfIDzriKI/D0ECk0
         1XGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584482; x=1798189282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AADQWEv1ZMqSW9bt7xIb3JL6kQCtGDJ5SgiCdst6AUw=;
        b=KI6flNZnuW7H5DoXhEPWIR+Bm6pskKXJ7HPf3B7YmKl1OMylRi30OV+F1KbFM5cOTq
         QNAPwlpdCVYGm/id3fzpKQGCANxkpIaj9MqcLQwZCKK7ZnF3Xyy5qW9+YCOJ6MgIOxGw
         +rz8anclOtHOwCk6oMuh629rtRMh2ietfPvzSZkcLmoAWA2aASe9/aLHtGTIAXSXyFnF
         46ZpQEfviR4mnb9VQpqMaKPj2FLebgCeZYAKJKmDXeC7ao4Dqd79a+QVOQrFtknFUoWm
         HGH5fTJb6twNcDj2sTd7RWzBAsZhcxFFzkb2IDK13wusURucdNzLg/KvEu/j+CFyfwjp
         1tEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584482; x=1798189282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AADQWEv1ZMqSW9bt7xIb3JL6kQCtGDJ5SgiCdst6AUw=;
        b=UhGB3LmaJaADN6Hu3ZB4zMuM/H7m1R3ZdrisUcCqqdpqbmdy5tgFHKboiXWUeYrL+F
         1g8dAAtK0UibZlXPA/gA86J8wJQAxiesFpwNwsLt7KSvNL2ACb8OgrNvmIDvL10Qj3p5
         wMKTXQm+ruRvfpT499gc7aHIvVieXlTusjWQhnckA8F0YOfiKIrYj1jgI4GaUokEMsr6
         A548pka6N+EWlVJnB2dGuzzSxFJayIeSuNPPGB9DEUecn9oo+EmQLcEBSxS7mZAX70I2
         8Il64k0aK4AXP6EbRR2T7aC1LS8LgKUKMK6kIkEb20B2ya5CeLgDvnUIYN9Snc4yBEtt
         CULw==
X-Forwarded-Encrypted: i=1; AL+hErGnSF+gUFAy4/weBdI3ht+5qW2KXDniQnseD0pedIwmfNxjs3LcFtKaysghS5ccXpSSH0JKYTHqJYroJ0Nimw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+i889WxHZGEgfZcAAd/rpRY7SYXwzQAqUZ6fw+RMEgX1ZE1bR
	/LnFG2HGIbgWKK12nv04Vl6LdLRmZepRt5WlAKBjx8QrIAI9WeTwTYMnqY0se0gRf0R3SY9X/Fn
	YQ14oIpOzDPjvqB8ek1738K9juZHB8NA=
X-Gm-Gg: AZFdTZcaTNvLtHUM6zt5LyZtyfEfh8t3AxKE2qF+FXTI4kk+GL75mAGl5GPm8mUGiI4
	JmaAa3y/aYxwX3rIL3YkU9HytR93D7ITgsz2ywYBFQ+xbI5tO+sLxtJY+tyJnYdxJOT2IVq44/Y
	H3X4ywYoS1l8rtEi1n1SwvW2qU5RNa+USP0npBJbix6NT3t+vkqgeutffEc8P+ODijFgfdTeeyS
	pOmW98PFy3i6Vk+g17HtEaPXbpqqtvZIAXTY6YqdXREWenacULa98LEB7Ik1Dj2rWm/FSP1ClH1
	DNHeMnzmDuXa3JrBT8KV3DY3JSHK+KlyFhGyRNuXKON6esGGuH5tcFGM+fWTFTUcsSHnzj1DjqC
	FY1H783Pj4dA1b5dBrltsoC4qHKyJjJgLb9wZxSmQoYdjgUOMW6YKDoa6aKt6QQGaeOoer/Jitj
	wEg+7o2UEdNWvMdKP68CY=
X-Received: by 2002:a05:6512:304e:b0:5c3:98a9:3648 with SMTP id
 2adb3069b0e04-5c55557b943mr1187530e87.11.1797584480144; Fri, 18 Dec 2026
 01:01:20 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204145156.2564382-1-poilandgginchi@gmail.com>
In-Reply-To: <20261204145156.2564382-1-poilandgginchi@gmail.com>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 17:01:08 +0800
X-Gm-Features: Aa3M54or8rhgEVPwAvO8SRCPyEGElRz_pp3naYk15lHvDXu58Hs2eFQPDcDpBCE
Message-ID: <CAGdLfDez=9eYXeZv9VF_97XbzXghdrUp-C+z1c=_Cfiui0g1wA@mail.gmail.com>
Subject: Re: [PATCH v3] rnull: reject device size overflow
To: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Asahi Lina <lina+kernel@asahilina.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Zhi Wang <zhiw@nvidia.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Carlos Llamas <cmllamas@google.com>, 
	Yingjie Wang <x-professor@outlook.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Reject sizes above BLK_DEV_MAX_SECTORS / SECTORS_PER_MIB in the
> configfs store before updating the saved size.

Hi Andreas and Jens,

Just a gentle ping on this patch. I've addressed Andreas's comments
from v2. Is there anything else I should change?

Thanks,
Shengqiang Zeng

Shengqiang Zeng <poilandgginchi@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=884=E6=97=A5=E5=91=A8=E4=BA=94 22:52=E5=86=99=E9=81=93=EF=BC=9A
>
> The configfs size attribute accepts any u64 value in MiB.
> NullBlkDevice::new() converts it to a count of 512-byte sectors with
> capacity_mib << (20 - SECTOR_SHIFT). Bits shifted out of the u64 are
> silently discarded, so 2^53 MiB becomes zero sectors and 2^53 + 1 MiB
> becomes 2048 sectors. Smaller values can also exceed
> BLK_DEV_MAX_SECTORS and are clamped by set_capacity().
>
> Reject sizes above BLK_DEV_MAX_SECTORS / SECTORS_PER_MIB in the
> configfs store before updating the saved size. Also use checked_mul()
> and check the resulting sector count in NullBlkDevice::new(),
> returning -EINVAL if either limit is exceeded. Validate capacity before
> allocating the tag set or queue data. This prevents a device from being
> created with a wrapped or clamped capacity.
>
> Apply the same overflow and capacity bounds proposed for C null_blk
> in the linked patch by Yingjie Wang.
>
> Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
> Link: https://lore.kernel.org/all/20261201140214.346038-1-x-professor@out=
look.com/
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
> Changes in v3:
> - Move MAX_CAPACITY_MIB to configfs.rs and make it private (Andreas).
> - Include the maintainers listed in the v2 review in the recipients.
>
> v2: https://lore.kernel.org/all/20261204094213.2149164-1-poilandgginchi@g=
mail.com/
>
> Changes in v2:
> - Move MAX_SECTORS and SECTORS_PER_MIB to rust/kernel/block.rs (Andreas).
> - Define MAX_SECTORS from the C BLK_DEV_MAX_SECTORS macro. Move the
>   macro to include/linux/blkdev.h and add a bindgen constant helper.
> - Use the shared block-layer constants in rnull.
>
> v1: https://lore.kernel.org/all/20261203115742.384873-1-poilandgginchi@gm=
ail.com/
>
> Applied with git am --whitespace=3Derror on v7.4-rc5 (fe6ff8d5d675).
> Build-tested rust/kernel.o, drivers/block/rnull/rnull.o and block/genhd.o
> on x86_64 with LLVM=3D1, CONFIG_RUST=3Dy and CONFIG_BLK_DEV_RUST_NULL=3Dy=
.
> The standalone capacity conversion model passes all nine tests.
>
>  block/blk.h                     |  1 -
>  drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
>  drivers/block/rnull/rnull.rs    | 11 ++++++++++-
>  include/linux/blkdev.h          |  2 ++
>  rust/bindings/bindings_helper.h |  1 +
>  rust/kernel/block.rs            |  6 ++++++
>  6 files changed, 37 insertions(+), 5 deletions(-)
>
> diff --git a/block/blk.h b/block/blk.h
> index 105fff157bfb..13fa24aa05ea 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -23,7 +23,6 @@ struct elv_change_ctx;
>   */
>  #define BLK_DEF_MAX_SECTORS_CAP        (SZ_4M >> SECTOR_SHIFT)
>
> -#define        BLK_DEV_MAX_SECTORS     (LLONG_MAX >> 9)
>  #define        BLK_MIN_SEGMENT_SIZE    4096
>
>  /* Max future timer expiry for timeouts */
> diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/config=
fs.rs
> index 34ef96fa125f..a6f5268314c0 100644
> --- a/drivers/block/rnull/configfs.rs
> +++ b/drivers/block/rnull/configfs.rs
> @@ -2,9 +2,12 @@
>
>  use super::NullBlkDevice;
>  use kernel::{
> -    block::mq::gen_disk::{
> -        GenDisk,
> -        GenDiskBuilder, //
> +    block::{
> +        self,
> +        mq::gen_disk::{
> +            GenDisk,
> +            GenDiskBuilder, //
> +        }, //
>      },
>      configfs::{
>          self,
> @@ -25,6 +28,9 @@ use kernel::{
>      sync::Mutex, //
>  };
>
> +/// Maximum capacity in MiB that does not exceed [`block::MAX_SECTORS`].
> +const MAX_CAPACITY_MIB: u64 =3D block::MAX_SECTORS / block::SECTORS_PER_=
MIB;
> +
>  pub(crate) fn subsystem() -> impl PinInit<kernel::configfs::Subsystem<Co=
nfig>, Error> {
>      let item_type =3D configfs_attrs! {
>          container: configfs::Subsystem<Config>,
> @@ -247,6 +253,15 @@ impl configfs::AttributeOperations<3> for DeviceConf=
ig {
>          let text =3D core::str::from_utf8(page)?.trim();
>          let value =3D text.parse::<u64>().map_err(|_| EINVAL)?;
>
> +        // `NullBlkDevice::new()` converts MiB to 512-byte sectors by
> +        // multiplying by `SECTORS_PER_MIB`. Reject values that would ov=
erflow
> +        // that conversion, or that exceed the maximum block device capa=
city,
> +        // instead of letting the device be created with a silently trun=
cated
> +        // or clamped capacity.
> +        if value > MAX_CAPACITY_MIB {
> +            return Err(EINVAL);
> +        }
> +
>          guard.capacity_mib =3D value;
>          Ok(())
>      }
> diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
> index 13048cea8bb0..269f55d65168 100644
> --- a/drivers/block/rnull/rnull.rs
> +++ b/drivers/block/rnull/rnull.rs
> @@ -59,12 +59,21 @@ impl NullBlkDevice {
>          capacity_mib: u64,
>          irq_mode: IRQMode,
>      ) -> Result<GenDisk<Self>> {
> +        // Reject capacities that cannot be represented as a 512-byte se=
ctor
> +        // count instead of silently truncating the shifted-out bits, an=
d
> +        // reject capacities that the block layer would have to clamp to
> +        // `BLK_DEV_MAX_SECTORS`.
> +        let capacity_sectors =3D capacity_mib
> +            .checked_mul(block::SECTORS_PER_MIB)
> +            .filter(|sectors| *sectors <=3D block::MAX_SECTORS)
> +            .ok_or(EINVAL)?;
> +
>          let tagset =3D Arc::pin_init(TagSet::new(1, 256, 1), GFP_KERNEL)=
?;
>
>          let queue_data =3D Box::new(QueueData { irq_mode }, GFP_KERNEL)?=
;
>
>          gen_disk::GenDiskBuilder::new()
> -            .capacity_sectors(capacity_mib << (20 - block::SECTOR_SHIFT)=
)
> +            .capacity_sectors(capacity_sectors)
>              .logical_block_size(block_size)?
>              .physical_block_size(block_size)?
>              .rotational(rotational)
> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 215753171cef..3acdcb895394 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -58,6 +58,8 @@ extern const struct class block_class;
>  #define DISK_MAX_PARTS                 256
>  #define DISK_NAME_LEN                  32
>
> +#define        BLK_DEV_MAX_SECTORS     (LLONG_MAX >> 9)
> +
>  #define PARTITION_META_INFO_VOLNAMELTH 64
>  /*
>   * Enough for the string representation of any kind of UUID plus NULL.
> diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_hel=
per.h
> index 3791af0aadc7..d9ff2be53e17 100644
> --- a/rust/bindings/bindings_helper.h
> +++ b/rust/bindings/bindings_helper.h
> @@ -123,6 +123,7 @@ const gfp_t RUST_CONST_HELPER_GFP_NOWAIT =3D GFP_NOWA=
IT;
>  const gfp_t RUST_CONST_HELPER___GFP_ZERO =3D __GFP_ZERO;
>  const gfp_t RUST_CONST_HELPER___GFP_HIGHMEM =3D ___GFP_HIGHMEM;
>  const gfp_t RUST_CONST_HELPER___GFP_NOWARN =3D ___GFP_NOWARN;
> +const u64 RUST_CONST_HELPER_BLK_DEV_MAX_SECTORS =3D BLK_DEV_MAX_SECTORS;
>  const blk_features_t RUST_CONST_HELPER_BLK_FEAT_ROTATIONAL =3D BLK_FEAT_=
ROTATIONAL;
>  const fop_flags_t RUST_CONST_HELPER_FOP_UNSIGNED_OFFSET =3D FOP_UNSIGNED=
_OFFSET;
>
> diff --git a/rust/kernel/block.rs b/rust/kernel/block.rs
> index 32c8d865afb6..99548379c73d 100644
> --- a/rust/kernel/block.rs
> +++ b/rust/kernel/block.rs
> @@ -4,6 +4,9 @@
>
>  pub mod mq;
>
> +/// Maximum sector count accepted by the block layer.
> +pub const MAX_SECTORS: u64 =3D bindings::BLK_DEV_MAX_SECTORS;
> +
>  /// Bit mask for masking out [`SECTOR_SIZE`].
>  pub const SECTOR_MASK: u32 =3D bindings::SECTOR_MASK;
>
> @@ -13,6 +16,9 @@ pub const SECTOR_SHIFT: u32 =3D bindings::SECTOR_SHIFT;
>  /// Size of a sector.
>  pub const SECTOR_SIZE: u32 =3D bindings::SECTOR_SIZE;
>
> +/// Number of 512-byte sectors in one MiB.
> +pub const SECTORS_PER_MIB: u64 =3D 1 << (20 - SECTOR_SHIFT);
> +
>  /// The difference between the size of a page and the size of a sector,
>  /// expressed as a power of two.
>  pub const PAGE_SECTORS_SHIFT: u32 =3D bindings::PAGE_SECTORS_SHIFT;
> --
> 2.43.0
>
