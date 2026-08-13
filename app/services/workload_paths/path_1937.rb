# frozen_string_literal: true

module WorkloadPaths
  class Path1937
    INDEX = 1937
    MODEL_OFFSETS = [83, 113, 128, 139, 146, 153, 136, 50, 94, 159].freeze
    SALT = 51512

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
