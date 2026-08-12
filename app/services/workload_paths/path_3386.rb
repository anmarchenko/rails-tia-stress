# frozen_string_literal: true

module WorkloadPaths
  class Path3386
    INDEX = 3386
    MODEL_OFFSETS = [46, 141, 91, 100, 196, 93, 32, 85, 59, 185, 78].freeze
    SALT = 31989
    SHIFT = 4
    WINDOW = 3
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3386-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
