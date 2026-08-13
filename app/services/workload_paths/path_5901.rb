# frozen_string_literal: true

module WorkloadPaths
  class Path5901
    INDEX = 5901
    MODEL_OFFSETS = [78, 121, 170, 100, 146, 81, 55, 61].freeze
    SALT = 12974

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
