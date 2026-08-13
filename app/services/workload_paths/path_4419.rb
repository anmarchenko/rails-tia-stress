# frozen_string_literal: true

module WorkloadPaths
  class Path4419
    INDEX = 4419
    MODEL_OFFSETS = [18, 116, 155, 65, 85, 105, 178, 179, 139, 114, 76, 165].freeze
    SALT = 64017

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
