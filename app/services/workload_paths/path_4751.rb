# frozen_string_literal: true

module WorkloadPaths
  class Path4751
    INDEX = 4751
    MODEL_OFFSETS = [160, 0, 142, 169, 47, 93, 91, 150, 137, 136].freeze
    SALT = 37526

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
