# frozen_string_literal: true

module WorkloadPaths
  class Path5656
    INDEX = 5656
    MODEL_OFFSETS = [119, 45, 122, 87, 55, 61, 17, 196].freeze
    SALT = 35669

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
