# frozen_string_literal: true

module WorkloadPaths
  class Path5891
    INDEX = 5891
    MODEL_OFFSETS = [137, 151, 131, 1, 155, 22, 72, 49, 42, 90].freeze
    SALT = 83763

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
