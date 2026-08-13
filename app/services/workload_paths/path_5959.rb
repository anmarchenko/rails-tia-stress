# frozen_string_literal: true

module WorkloadPaths
  class Path5959
    INDEX = 5959
    MODEL_OFFSETS = [150, 148, 39, 117, 103, 27, 158, 30, 184, 160].freeze
    SALT = 86879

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
