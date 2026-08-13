# frozen_string_literal: true

module WorkloadPaths
  class Path1773
    INDEX = 1773
    MODEL_OFFSETS = [160, 133, 107, 172, 151].freeze
    SALT = 60933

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
