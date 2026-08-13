# frozen_string_literal: true

module WorkloadPaths
  class Path1978
    INDEX = 1978
    MODEL_OFFSETS = [15, 54, 139, 116, 43, 144, 115, 121, 177, 198].freeze
    SALT = 57477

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
