# frozen_string_literal: true

module WorkloadPaths
  class Path1151
    INDEX = 1151
    MODEL_OFFSETS = [178, 150, 97, 26, 172, 104, 175].freeze
    SALT = 72853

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
