# frozen_string_literal: true

module WorkloadPaths
  class Path5787
    INDEX = 5787
    MODEL_OFFSETS = [198, 3, 75, 186, 141, 36, 153, 166, 55, 118].freeze
    SALT = 83677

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
