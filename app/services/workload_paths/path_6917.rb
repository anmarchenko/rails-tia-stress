# frozen_string_literal: true

module WorkloadPaths
  class Path6917
    INDEX = 6917
    MODEL_OFFSETS = [178, 12, 177, 147, 158, 50, 116, 194, 49, 110, 139].freeze
    SALT = 39336
    SHIFT = 16
    WINDOW = 2
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6917-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
