# frozen_string_literal: true

module WorkloadPaths
  class Path1899
    INDEX = 1899
    MODEL_OFFSETS = [98, 59, 130, 82, 71, 183, 16, 195].freeze
    SALT = 24647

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
