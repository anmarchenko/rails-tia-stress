# frozen_string_literal: true

module WorkloadPaths
  class Path5844
    INDEX = 5844
    MODEL_OFFSETS = [150, 83, 113, 75, 158, 136, 131, 43, 142, 51].freeze
    SALT = 21222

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
