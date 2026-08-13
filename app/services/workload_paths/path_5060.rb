# frozen_string_literal: true

module WorkloadPaths
  class Path5060
    INDEX = 5060
    MODEL_OFFSETS = [31, 59, 107, 165, 25, 101, 15, 6].freeze
    SALT = 11984

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
