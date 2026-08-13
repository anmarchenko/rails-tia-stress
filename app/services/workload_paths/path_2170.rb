# frozen_string_literal: true

module WorkloadPaths
  class Path2170
    INDEX = 2170
    MODEL_OFFSETS = [13, 139, 69, 11, 64, 169, 70, 22, 136].freeze
    SALT = 39982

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
