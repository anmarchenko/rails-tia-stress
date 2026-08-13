# frozen_string_literal: true

module WorkloadPaths
  class Path5044
    INDEX = 5044
    MODEL_OFFSETS = [145, 114, 102, 90, 188, 25, 43, 131].freeze
    SALT = 66545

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
