# frozen_string_literal: true

module WorkloadPaths
  class Path3353
    INDEX = 3353
    MODEL_OFFSETS = [111, 98, 51, 160, 199, 19, 7, 80, 152, 123, 87, 171].freeze
    SALT = 17071
    SHIFT = 1
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3353-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
