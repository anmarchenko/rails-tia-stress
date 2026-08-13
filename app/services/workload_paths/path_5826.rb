# frozen_string_literal: true

module WorkloadPaths
  class Path5826
    INDEX = 5826
    MODEL_OFFSETS = [84, 4, 71, 25, 54, 191, 80, 160, 50, 159, 116].freeze
    SALT = 53189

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
