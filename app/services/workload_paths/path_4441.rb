# frozen_string_literal: true

module WorkloadPaths
  class Path4441
    INDEX = 4441
    MODEL_OFFSETS = [133, 55, 40, 150, 114, 80, 29, 99, 153, 61].freeze
    SALT = 57022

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
