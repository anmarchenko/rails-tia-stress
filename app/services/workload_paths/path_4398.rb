# frozen_string_literal: true

module WorkloadPaths
  class Path4398
    INDEX = 4398
    MODEL_OFFSETS = [35, 177, 23, 197, 141, 196, 142, 40, 3, 138].freeze
    SALT = 50155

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
