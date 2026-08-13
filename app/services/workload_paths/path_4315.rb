# frozen_string_literal: true

module WorkloadPaths
  class Path4315
    INDEX = 4315
    MODEL_OFFSETS = [17, 93, 104, 53, 109, 115, 91, 114, 44, 193, 9, 60].freeze
    SALT = 82341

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
