# frozen_string_literal: true

module WorkloadPaths
  class Path0846
    INDEX = 846
    MODEL_OFFSETS = [14, 45, 84, 29, 159].freeze
    SALT = 52088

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
