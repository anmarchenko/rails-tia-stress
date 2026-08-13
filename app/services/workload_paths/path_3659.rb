# frozen_string_literal: true

module WorkloadPaths
  class Path3659
    INDEX = 3659
    MODEL_OFFSETS = [58, 137, 2, 159, 18, 158, 110].freeze
    SALT = 93069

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
