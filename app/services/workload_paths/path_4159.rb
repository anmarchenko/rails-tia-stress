# frozen_string_literal: true

module WorkloadPaths
  class Path4159
    INDEX = 4159
    MODEL_OFFSETS = [94, 68, 158, 53, 81, 83, 104, 102].freeze
    SALT = 38652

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
