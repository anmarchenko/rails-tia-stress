# frozen_string_literal: true

module WorkloadPaths
  class Path4723
    INDEX = 4723
    MODEL_OFFSETS = [127, 103, 20, 80, 21, 148, 122, 167, 158, 71].freeze
    SALT = 32679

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
