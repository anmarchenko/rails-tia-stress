# frozen_string_literal: true

module WorkloadPaths
  class Path0123
    INDEX = 123
    MODEL_OFFSETS = [127, 112, 52, 114, 4, 81, 122].freeze
    SALT = 99002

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
