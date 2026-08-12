# frozen_string_literal: true

module WorkloadPaths
  class Path3281
    INDEX = 3281
    MODEL_OFFSETS = [48, 75, 163, 123, 133, 108, 80, 17, 53, 199, 136].freeze
    SALT = 60507
    SHIFT = 19
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3281-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
