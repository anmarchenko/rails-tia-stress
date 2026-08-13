# frozen_string_literal: true

module WorkloadPaths
  class Path4692
    INDEX = 4692
    MODEL_OFFSETS = [72, 96, 40, 64, 158, 142, 91, 15, 136, 124, 31, 130].freeze
    SALT = 70374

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
