# frozen_string_literal: true

module WorkloadPaths
  class Path4561
    INDEX = 4561
    MODEL_OFFSETS = [57, 116, 130, 125, 115, 151, 36, 140, 160, 119, 164].freeze
    SALT = 14469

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
