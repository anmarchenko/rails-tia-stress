# frozen_string_literal: true

module WorkloadPaths
  class Path0047
    INDEX = 47
    MODEL_OFFSETS = [99, 37, 154, 166, 35, 69, 93, 115, 161, 46, 3].freeze
    SALT = 73811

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
