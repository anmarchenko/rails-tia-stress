# frozen_string_literal: true

module WorkloadPaths
  class Path0559
    INDEX = 559
    MODEL_OFFSETS = [8, 130, 199, 157, 11, 47, 158, 92, 25, 40, 189, 152].freeze
    SALT = 54595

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
