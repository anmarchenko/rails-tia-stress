# frozen_string_literal: true

module WorkloadPaths
  class Path5778
    INDEX = 5778
    MODEL_OFFSETS = [111, 112, 20, 174, 130, 168, 24, 67, 116, 19, 114, 177].freeze
    SALT = 53018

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
