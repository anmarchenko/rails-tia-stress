# frozen_string_literal: true

module WorkloadPaths
  class Path0411
    INDEX = 411
    MODEL_OFFSETS = [118, 22, 10, 157, 148, 100, 142, 67, 19, 21, 32].freeze
    SALT = 22691
    SHIFT = 22
    WINDOW = 2
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0411-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
