# frozen_string_literal: true

module WorkloadPaths
  class Path4023
    INDEX = 4023
    MODEL_OFFSETS = [27, 22, 153, 67, 51].freeze
    SALT = 99273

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
