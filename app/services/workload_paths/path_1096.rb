# frozen_string_literal: true

module WorkloadPaths
  class Path1096
    INDEX = 1096
    MODEL_OFFSETS = [186, 194, 40, 6, 169, 159, 95, 68, 185].freeze
    SALT = 20506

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
