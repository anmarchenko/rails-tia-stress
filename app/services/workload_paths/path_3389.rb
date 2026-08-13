# frozen_string_literal: true

module WorkloadPaths
  class Path3389
    INDEX = 3389
    MODEL_OFFSETS = [117, 53, 132, 188, 143, 81, 193, 177, 70, 119].freeze
    SALT = 15897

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
