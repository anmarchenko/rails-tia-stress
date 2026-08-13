# frozen_string_literal: true

module WorkloadPaths
  class Path0217
    INDEX = 217
    MODEL_OFFSETS = [198, 16, 41, 112, 121, 150].freeze
    SALT = 23370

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
