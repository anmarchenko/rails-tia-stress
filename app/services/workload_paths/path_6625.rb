# frozen_string_literal: true

module WorkloadPaths
  class Path6625
    INDEX = 6625
    MODEL_OFFSETS = [24, 198, 105, 69, 68, 49, 190, 23, 95, 106, 26].freeze
    SALT = 63985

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
