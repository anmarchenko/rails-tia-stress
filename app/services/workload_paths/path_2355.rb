# frozen_string_literal: true

module WorkloadPaths
  class Path2355
    INDEX = 2355
    MODEL_OFFSETS = [187, 154, 191, 25, 153, 124, 95, 175, 158, 67].freeze
    SALT = 24922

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
