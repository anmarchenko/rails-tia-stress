# frozen_string_literal: true

module WorkloadPaths
  class Path4003
    INDEX = 4003
    MODEL_OFFSETS = [153, 120, 136, 43, 2, 7, 131, 76, 187, 101].freeze
    SALT = 34241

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
