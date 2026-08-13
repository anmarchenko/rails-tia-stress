# frozen_string_literal: true

module WorkloadPaths
  class Path1788
    INDEX = 1788
    MODEL_OFFSETS = [55, 87, 192, 152, 133, 187, 18, 12, 65, 130].freeze
    SALT = 20055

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
