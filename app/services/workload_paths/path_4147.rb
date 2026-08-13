# frozen_string_literal: true

module WorkloadPaths
  class Path4147
    INDEX = 4147
    MODEL_OFFSETS = [72, 154, 51, 185, 146, 33, 150, 90].freeze
    SALT = 87738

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
