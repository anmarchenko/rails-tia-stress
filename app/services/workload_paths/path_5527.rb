# frozen_string_literal: true

module WorkloadPaths
  class Path5527
    INDEX = 5527
    MODEL_OFFSETS = [126, 1, 160, 183, 70, 15, 54, 113, 185, 171, 7, 112].freeze
    SALT = 75379
    SHIFT = 18
    WINDOW = 5
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5527-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
