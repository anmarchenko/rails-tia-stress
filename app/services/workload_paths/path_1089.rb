# frozen_string_literal: true

module WorkloadPaths
  class Path1089
    INDEX = 1089
    MODEL_OFFSETS = [19, 88, 45].freeze
    SALT = 65470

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
