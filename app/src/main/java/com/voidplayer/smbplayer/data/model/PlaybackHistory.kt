package com.voidplayer.smbplayer.data.model

import androidx.room.Entity
import androidx.room.PrimaryKey

/**
 * Tracks the playback position of a video.
 */
@Entity(tableName = "playback_history")
data class PlaybackHistory(
    @PrimaryKey
    val path: String,         // Full SMB path to the video
    val serverId: Long,
    val name: String,
    val position: Long,       // Playback position in ms
    val duration: Long,      // Total duration in ms
    val lastPlayed: Long      // Timestamp of last play
)
