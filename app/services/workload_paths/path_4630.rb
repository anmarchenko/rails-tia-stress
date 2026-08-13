# frozen_string_literal: true

module WorkloadPaths
  class Path4630
    INDEX = 4630
    MODEL_OFFSETS = [71, 59, 27, 29, 65].freeze
    SALT = 19009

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
