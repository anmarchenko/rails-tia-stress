# frozen_string_literal: true

module WorkloadPaths
  class Path6581
    INDEX = 6581
    MODEL_OFFSETS = [59, 94, 68, 156, 180, 147, 65, 197].freeze
    SALT = 33534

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
